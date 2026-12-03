package app.morphe.patches.pixelcamera.video

import app.morphe.patcher.patch.bytecodePatch
import app.morphe.patcher.util.smali.toInstructions
import com.android.tools.smali.dexlib2.Opcode
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction
import app.morphe.patches.pixelcamera.PixelCameraPatchUtils
import app.morphe.patches.pixelcamera.looks.cameraLooksPatch

val videoLensSwitchingPatch = bytecodePatch(
    name = "Seamless Video Lens Switching & Zoom Smoothing",
    description = "Smooths video zoom-button transitions with distance-based timing and preserves device-specific lens availability.",
    default = true
) {
    dependsOn(cameraLooksPatch)

    compatibleWith(
        "com.google.android.GoogleCamera" to setOf("11.1.040.982810059.19")
    )
    execute {
        mutableClassDefByOrNull("Lkmn;")?.methods?.firstOrNull {
            it.name == "eW" && it.parameterTypes == listOf("Ljava/lang/Object;")
        }?.let { method ->
            val impl = method.implementation ?: return@let
            val setDuration = impl.instructions.indexOfFirst {
                (it as? ReferenceInstruction)?.reference?.toString() ==
                    "Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;"
            }
            check(setDuration > 0 && impl.instructions[setDuration - 1].opcode == Opcode.INT_TO_LONG) {
                "Unexpected video zoom animator in Lkmn;"
            }
            val hook = """
                invoke-static {v2, v5, v0, v3, p1}, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->configure(Lkmo;Landroid/animation/ValueAnimator;FFI)I
                move-result p1
                int-to-long v6, p1
            """.trimIndent().toInstructions(method)
            // Replace the branch target so each stock duration path runs the hook.
            impl.replaceInstruction(setDuration - 1, hook[0])
            impl.addInstruction(setDuration, hook[1])
            impl.addInstruction(setDuration + 1, hook[2])
        }

        // Intercept video lens switching, zoom curve preset, duration, and 1 Euro filter flags via TomteInitHelper
        mutableClassDefByOrNull("Lksf;")?.let { clazz ->
            PixelCameraPatchUtils.hookKlmFlags(clazz)
            PixelCameraPatchUtils.hookKlmFlagA(clazz)
            PixelCameraPatchUtils.hookKlmFlagR(clazz)
        }
    }
}

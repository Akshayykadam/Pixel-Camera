package app.morphe.patches.pixelcamera.video

import app.morphe.patcher.extensions.InstructionExtensions.addInstructionsWithLabels
import app.morphe.patcher.patch.bytecodePatch
import app.morphe.patcher.util.smali.ExternalLabel
import app.morphe.patches.pixelcamera.PixelCameraPatchUtils
import app.morphe.patches.pixelcamera.looks.cameraLooksPatch

val av1VideoEncodingPatch = bytecodePatch(
    name = "AV1 Video Hardware Encoding",
    description = "Unlocks AV1 hardware video recording in Video settings on supported Tensor hardware (Pixel 8 and Pixel 9 series) with automatic fallback to standard formats on older devices and graceful fallback to HEVC for 10-bit HDR recording.",
    default = true
) {
    dependsOn(cameraLooksPatch)

    compatibleWith(
        "com.google.android.GoogleCamera" to setOf("11.1.040.982810059.19")
    )
    execute {
        // Intercept camcorder AV1 flags (camcorder.jellybean_setting & camcorder_jellybean_feature) via TomteInitHelper
        mutableClassDefByOrNull("Lksf;")?.let { clazz ->
            PixelCameraPatchUtils.hookKlmFlags(clazz)
        }

        // Graceful fallback to HEVC when 10-bit HDR is enabled alongside AV1
        mutableClassDefByOrNull("Lfzf;")?.let { clazz ->
            clazz.methods.firstOrNull {
                it.name == "d" && it.parameterTypes == listOf("Ljava/lang/String;", "I") && it.returnType == "Lyqc;"
            }?.let { method ->
                val stock = method.implementation?.instructions?.firstOrNull() ?: return@let
                method.addInstructionsWithLabels(
                    0,
                    """
                        const-string v0, "video/av01"
                        invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                        move-result v0
                        if-eqz v0, :stock_d
                        sget-object p0, Lyuh;->a:Lyqc;
                        return-object p0
                    """.trimIndent(),
                    ExternalLabel("stock_d", stock)
                )
            }
            clazz.methods.firstOrNull {
                it.name == "h" &&
                    it.parameterTypes == listOf("Landroid/media/MediaCodecInfo;", "Ljava/lang/String;", "Lemu;") &&
                    it.returnType == "Z"
            }?.let { method ->
                val stock = method.implementation?.instructions?.firstOrNull() ?: return@let
                method.addInstructionsWithLabels(
                    0,
                    """
                        const-string v0, "video/av01"
                        invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                        move-result v0
                        if-eqz v0, :stock_h
                        const/4 v0, 0x0
                        return v0
                    """.trimIndent(),
                    ExternalLabel("stock_h", stock)
                )
            }
        }
    }
}

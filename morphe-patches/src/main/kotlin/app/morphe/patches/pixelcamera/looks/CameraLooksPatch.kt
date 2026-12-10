package app.morphe.patches.pixelcamera.looks

import app.morphe.patcher.extensions.InstructionExtensions.addInstructionsWithLabels
import app.morphe.patcher.extensions.InstructionExtensions.removeInstructions
import app.morphe.patcher.patch.bytecodePatch
import app.morphe.patcher.util.proxy.mutableTypes.MutableClass
import app.morphe.patcher.util.proxy.mutableTypes.MutableField
import app.morphe.patcher.util.proxy.mutableTypes.MutableMethod
import app.morphe.patcher.util.smali.ExternalLabel
import app.morphe.patcher.util.smali.toInstructions
import app.morphe.patches.pixelcamera.PixelCameraPatchUtils
import com.android.tools.smali.dexlib2.AccessFlags
import com.android.tools.smali.dexlib2.Opcode
import com.android.tools.smali.dexlib2.builder.MutableMethodImplementation
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction10x
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction20t
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction31i
import com.android.tools.smali.dexlib2.iface.instruction.FiveRegisterInstruction
import com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction3rc
import com.android.tools.smali.dexlib2.iface.reference.FieldReference
import com.android.tools.smali.dexlib2.iface.reference.MethodReference
import com.android.tools.smali.dexlib2.iface.reference.StringReference
import com.android.tools.smali.dexlib2.immutable.ImmutableField
import com.android.tools.smali.dexlib2.immutable.ImmutableMethod
import com.android.tools.smali.dexlib2.immutable.ImmutableMethodParameter

private fun patchViewThreadDiagnostics(diagnostics: MutableClass?, listener: MutableClass?) {
    val listenerType = "Landroid/view/View\$CalledFromWrongThreadListener;"
    val constructor = checkNotNull(diagnostics).methods.single {
        it.name == "<init>" && it.parameterTypes == listOf("Landroid/content/Context;", "Lwqu;")
    }
    val code = checkNotNull(constructor.implementation)
    val firstListenerInstruction = code.instructions.indexOfFirst {
        (it as? ReferenceInstruction)?.reference?.toString() ==
            "Lwqu;->b:$listenerType"
    }
    check(firstListenerInstruction >= 0 && code.instructions.last().opcode == Opcode.RETURN_VOID) {
        "Unexpected view-thread diagnostic registration in Lurd;"
    }

    val listenerClass = checkNotNull(listener)
    val listenerMethod = MutableMethod(ImmutableMethod(
        listenerClass.type, "registerViewThreadListener",
        listOf(ImmutableMethodParameter("Lwqu;", null, null)), "V",
        AccessFlags.PUBLIC.value or AccessFlags.STATIC.value, null, null, MutableMethodImplementation(2)
    ))
    val listenerCode = checkNotNull(listenerMethod.implementation)
    listenerCode.addInstruction(BuilderInstruction10x(Opcode.RETURN_VOID))
    listenerMethod.addInstructionsWithLabels(0, """
        iget-object v0, p0, Lwqu;->b:$listenerType
        if-nez v0, :done
        new-instance v0, Lwqs;
        invoke-direct {v0}, Ljava/lang/Object;-><init>()V
        iput-object v0, p0, Lwqu;->b:$listenerType
        invoke-static {v0}, Landroid/view/View;->registerCalledFromWrongThreadListener($listenerType)V
    """.trimIndent(), ExternalLabel("done", listenerCode.instructions[0]))
    listenerClass.methods.add(listenerMethod)

    val listenerInstructionCount = code.instructions.lastIndex - firstListenerInstruction
    constructor.removeInstructions(firstListenerInstruction, listenerInstructionCount)
    constructor.addInstructionsWithLabels(firstListenerInstruction, """
        sget p0, Landroid/os/Build${'$'}VERSION;->SDK_INT:I
        const/16 p1, 0x25
        if-lt p0, p1, :done
        invoke-static {p2}, Lwqs;->registerViewThreadListener(Lwqu;)V
    """.trimIndent(), ExternalLabel("done", code.instructions.last()))
}

private fun patchCamera2PlatformCompatibility(reader: MutableClass, provider: MutableClass, rawRequests: MutableClass) {
    val helper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"
    val builder = "Landroid/hardware/camera2/MultiResolutionImageReader\$Builder;"
    val constructor = reader.methods.single { it.name == "<init>" }
    val readerCode = checkNotNull(constructor.implementation)
    val firstBuilderInstruction = readerCode.instructions.indexOfFirst {
        it.opcode == Opcode.NEW_INSTANCE && (it as? ReferenceInstruction)?.reference?.toString() == builder
    }
    val builderResult = readerCode.instructions.indexOfFirst {
        (it as? ReferenceInstruction)?.reference?.toString() ==
            "${builder}->build()Landroid/hardware/camera2/MultiResolutionImageReader;"
    } + 1
    check(firstBuilderInstruction >= 0 && builderResult > firstBuilderInstruction &&
        readerCode.instructions[builderResult].opcode == Opcode.MOVE_RESULT_OBJECT) {
        "Unexpected multi-resolution camera reader setup in Lyk;"
    }
    constructor.removeInstructions(firstBuilderInstruction, builderResult - firstBuilderInstruction + 1)
    """
        move-object/from16 v15, v21
        move/from16 v12, p3
        invoke-static {v6, v9, v3, v15, v12}, $helper->newMultiResolutionReader(Ljava/util/Collection;IILjava/lang/Long;Z)Landroid/hardware/camera2/MultiResolutionImageReader;
        move-result-object v18
    """.trimIndent().toInstructions(constructor).forEachIndexed { offset, instruction ->
        readerCode.addInstruction(firstBuilderInstruction + offset, instruction)
    }

    val keyType = "Landroid/hardware/camera2/CaptureRequest\$Key;"
    val stockKey = "Landroid/hardware/camera2/CaptureRequest;->LOGICAL_MULTI_CAMERA_ADDITIONAL_RESULTS:$keyType"
    val loadKey = "invoke-static {}, $helper->getAdditionalCameraResultsKey()$keyType"
    val optionalRequest = provider.methods.single { it.name == "a" && it.parameterTypes.isEmpty() }
    val providerCode = checkNotNull(optionalRequest.implementation)
    val keyLoad = providerCode.instructions.indexOfFirst {
        (it as? ReferenceInstruction)?.reference?.toString() == stockKey
    }
    check(keyLoad >= 0) { "Missing additional camera result key in Lwf;" }
    providerCode.replaceInstruction(keyLoad, loadKey.toInstructions(optionalRequest).single())
    optionalRequest.addInstructionsWithLabels(keyLoad + 1, """
        move-result-object p0
        if-nez p0, :supported
        invoke-static {}, Lrdb;->n()Lpfy;
        move-result-object p0
        return-object p0
    """.trimIndent(), ExternalLabel("supported", providerCode.instructions[keyLoad + 1]))

    val rawRequest = rawRequests.methods.single { it.name == "a" && it.parameterTypes.isEmpty() }
    val rawCode = checkNotNull(rawRequest.implementation)
    val rawKeyLoad = rawCode.instructions.indexOfFirst {
        (it as? ReferenceInstruction)?.reference?.toString() == stockKey
    }
    val finishRequests = rawCode.instructions.indexOfLast {
        (it as? ReferenceInstruction)?.reference?.toString() == "Ladpp;->f()Ljava/util/List;"
    }
    check(rawKeyLoad >= 0 && finishRequests > rawKeyLoad) { "Unexpected raw camera request list in Lipn;" }
    rawCode.replaceInstruction(rawKeyLoad, loadKey.toInstructions(rawRequest).single())
    rawRequest.addInstructionsWithLabels(rawKeyLoad + 1, """
        move-result-object p0
        if-eqz p0, :finish
    """.trimIndent(), ExternalLabel("finish", rawCode.instructions[finishRequests]))
}

private const val shotMetadata = "Lcom/google/googlex/gcam/ShotMetadata;"
private const val looksHelper = "Lcom/google/android/patch/cameralooks/TomteInitHelper;"

private fun patchCaptureLookState(context: MutableClass, metadata: MutableClass, callback: MutableClass) {
    for (clazz in listOf(context, metadata)) {
        clazz.fields.add(MutableField(ImmutableField(
            clazz.type, "patchCaptureLook", "[F", AccessFlags.PUBLIC.value, null, null, null
        )))
    }
    val contextConstructor = context.methods.single {
        it.name == "<init>" && it.parameterTypes == listOf("Lpcl;", "Lrbo;", "Lpjp;", "Lpjq;")
    }
    val contextCode = checkNotNull(contextConstructor.implementation)
    contextConstructor.addInstructionsWithLabels(contextCode.instructions.lastIndex, """
        invoke-static {p1}, ${looksHelper}->captureLookForPhoto(Lpcl;)[F
        move-result-object p1
        iput-object p1, p0, Luec;->patchCaptureLook:[F
    """.trimIndent())
    val copy = metadata.methods.single { it.name == "<init>" && it.parameterTypes == listOf(shotMetadata) }
    val copyCode = checkNotNull(copy.implementation)
    copy.addInstructionsWithLabels(copyCode.instructions.lastIndex, """
        iget-object v0, p1, ${shotMetadata}->patchCaptureLook:[F
        iput-object v0, p0, ${shotMetadata}->patchCaptureLook:[F
    """.trimIndent())
    val onImage = callback.methods.single {
        it.name == "a" && it.parameterTypes == listOf("I", "J", shotMetadata, "Laaab;")
    }
    onImage.addInstructionsWithLabels(0, """
        iget-object v0, p0, Lmwb;->a:Lmwd;
        iget-object v0, v0, Lmwd;->G:Luec;
        invoke-static {p4, v0}, ${looksHelper}->attachCaptureLook(${shotMetadata}Luec;)V
    """.trimIndent())
}

private fun patchLooksHelp(listener: MutableClass) {
    val click = listener.methods.single { it.name == "onClick" && it.parameterTypes == listOf("Landroid/view/View;") }
    val code = checkNotNull(click.implementation)
    val url = code.instructions.indexOfFirst {
        val reference = (it as? ReferenceInstruction)?.reference as? StringReference
        reference?.string == "https://g.co/pixeltips/tips_camera_looks"
    }
    check(url > 0 && code.instructions[url - 1].opcode == Opcode.NEW_INSTANCE)
    val start = url - 1
    val end = (url until code.instructions.size).first { code.instructions[it].opcode == Opcode.RETURN_VOID }
    val replacement = """
        iget-object p0, p0, Lizt;->a:Ljava/lang/Object;
        check-cast p0, Landroid/content/Context;
        invoke-static {p0}, ${looksHelper}->showCameraLooksHelp(Landroid/content/Context;)V
        return-void
    """.trimIndent().toInstructions(click)
    for ((offset, instruction) in replacement.withIndex()) {
        code.replaceInstruction(start + offset, instruction)
    }
    for (index in end downTo start + replacement.size) {
        code.removeInstruction(index)
    }
}

val cameraLooksPatch = bytecodePatch(
    name = "Camera Looks Backport",
    description = "Enables 10 Pixel 11 Camera Looks (four base styles and six creative presets) on Pixel 6 through Pixel 10, fixes Portrait Mode blur on all cameras, and resolves Pixel 10 photo saving.",
    default = true
) {
    extendWith("TomteInitHelper.dex")

    compatibleWith(
        "com.google.android.GoogleCamera" to setOf("11.1.040.982810059.19")
    )
    execute {
        patchCaptureLookState(
            checkNotNull(mutableClassDefByOrNull("Luec;")),
            checkNotNull(mutableClassDefByOrNull(shotMetadata)),
            checkNotNull(mutableClassDefByOrNull("Lmwb;")),
        )
        patchLooksHelp(checkNotNull(mutableClassDefByOrNull("Lizt;")))
        patchViewThreadDiagnostics(mutableClassDefByOrNull("Lurd;"), mutableClassDefByOrNull("Lwqs;"))
        patchCamera2PlatformCompatibility(
            checkNotNull(mutableClassDefByOrNull("Lyk;")),
            checkNotNull(mutableClassDefByOrNull("Lwf;")),
            checkNotNull(mutableClassDefByOrNull("Lipn;"))
        )
        // ── 1. Hook uyv (device eligibility) ────────────────────────────────────────────
        mutableClassDefByOrNull("Lvku;")?.let { clazz ->
            PixelCameraPatchUtils.forceReturnTrue(clazz, "l")
        }

        // ── 1b. Hook isk.a(Ltbp;)Z → always return true (unblocks Looks pipeline in Photo & Night Sight) ─
        mutableClassDefByOrNull("Lizk;")?.let { clazz ->
            PixelCameraPatchUtils.forceReturnTrue(clazz, "a")
        }

        // ── 2. Force Real Camera Looks Manager (qkp.smali) ──────────────────────────────
        mutableClassDefByOrNull("Lqur;")?.let { clazz ->
            val smali = """
                iget-object v0, p0, Lqur;->b:Lacnw;
                invoke-interface {v0}, Lacnw;->a()Ljava/lang/Object;
                move-result-object v0
                check-cast v0, Lqxb;
                return-object v0
            """.trimIndent()
            PixelCameraPatchUtils.replaceMethodBody(clazz, "b", "Lqxb;", smali)
        }

        // ── 3. Force Real Camera Looks State Provider (qkq.smali) ───────────────────────
        mutableClassDefByOrNull("Lqus;")?.let { clazz ->
            val smali = """
                iget-object v0, p0, Lqus;->b:Lacnw;
                invoke-interface {v0}, Lacnw;->a()Ljava/lang/Object;
                move-result-object v0
                check-cast v0, Lqwj;
                return-object v0
            """.trimIndent()
            PixelCameraPatchUtils.replaceMethodBody(clazz, "b", "Lqwj;", smali)
        }

        // ── 4. Force Real Camera Looks UI Controls (qut.smali) ───────────────────────────
        mutableClassDefByOrNull("Lqut;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "a" && it.returnType == "Ljava/lang/Object;" }?.let { method ->
                val impl = method.implementation ?: return@let
                val orElseIdx = impl.instructions.indexOfFirst {
                    (it as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString()?.contains("orElse") == true
                }
                if (orElseIdx != -1) {
                    val gotoIdx = impl.instructions.subList(orElseIdx, impl.instructions.size).indexOfFirst {
                        it.opcode == Opcode.GOTO || it.opcode == Opcode.GOTO_16 || it.opcode == Opcode.GOTO_32
                    }
                    if (gotoIdx != -1) {
                        val absGotoIdx = orElseIdx + gotoIdx
                        val startIdx = maxOf(0, orElseIdx - 1)
                        for (i in startIdx..absGotoIdx) {
                            impl.replaceInstruction(i, BuilderInstruction10x(Opcode.NOP))
                        }
                    }
                }
            }
        }

        // Treat saved Flat, Buffalo, and Dijon selections as Original.
        mutableClassDefByOrNull("Lqtk;")?.let { clazz ->
            val lookup = clazz.methods.single { it.name == "g" && it.parameterTypes == listOf("I") && it.returnType == "Lqvj;" }
            val code = checkNotNull(lookup.implementation)
            val removed = setOf("Lqvd;", "Lqvg;", "Lqvi;")
            for ((index, instruction) in code.instructions.withIndex()) {
                val field = (instruction as? ReferenceInstruction)?.reference as? FieldReference
                if (field != null && field.definingClass in removed && field.name == "a") {
                    val original = "sget-object p0, Lqux;->a:Lqux;".toInstructions(lookup).single()
                    code.replaceInstruction(index, original)
                }
            }
        }

        // Notify the viewfinder when the selected Look changes.
        mutableClassDefByOrNull("Lqxg;")?.let { clazz ->
            // Unconditionally allow looks in all camera modes
            PixelCameraPatchUtils.forceReturnTrue(clazz, "j")
            PixelCameraPatchUtils.forceReturnTrue(clazz, "k")

            clazz.methods.firstOrNull { it.name == "<init>" }?.let { method ->
                val impl = method.implementation ?: return@let
                // Initialize the renderer from the controller's selected Look.
                val selection = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString() ==
                        "Lqxg;->d(Lqvj;Lqvj;Ltbp;)Lqxy;"
                }
                check(selection >= 0) { "Missing initial Look in qxg constructor" }
                val notify = "invoke-static {p3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookObjectSelected(Lqvj;)V"
                impl.addInstruction(selection, notify.toInstructions(method).single())
            }

            // 5b. Notify TomteInitHelper on Look Selection (b, c, g)
            for (methodName in listOf("b", "c", "g")) {
                clazz.methods.firstOrNull {
                    it.name == methodName &&
                    it.parameterTypes.size == 1 &&
                    it.parameterTypes[0] == "Lqvj;"
                }?.let { method ->
                    val impl = method.implementation ?: return@let
                    val hookSmali = """
                        invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookObjectSelected(Lqvj;)V
                    """.trimIndent()
                    try {
                        val instructions = hookSmali.toInstructions(method)
                        var insertPos = 0
                        for (ins in instructions) {
                            impl.addInstruction(insertPos++, ins)
                        }
                    } catch (_: Throwable) {}

                    if (methodName == "c") {
                        // Sync pref_hdr_sauce_key (e()) when selecting an HDR Quick Control Look.
                        val kIdx = impl.instructions.indexOfFirst { ins ->
                            (ins as? ReferenceInstruction)?.reference?.toString() == "Lqxg;->k(Ltbp;)Z"
                        }
                        if (kIdx != -1) {
                            val fIdx = impl.instructions.drop(kIdx + 1).indexOfFirst { ins ->
                                (ins as? ReferenceInstruction)?.reference?.toString() == "Lqxg;->f()Lusf;"
                            }
                            if (fIdx != -1) {
                                method.addInstructionsWithLabels(
                                    kIdx + 1 + fIdx,
                                    """
                                        invoke-static {}, Lqtk;->h()Lyqc;
                                        move-result-object v0
                                        invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
                                        move-result v0
                                        if-eqz v0, :cond_skip_hdr_sync
                                        invoke-direct {p0}, Lqxg;->e()Lusf;
                                        move-result-object v0
                                        invoke-interface {v0, p1}, Lusf;->a(Ljava/lang/Object;)V
                                        :cond_skip_hdr_sync
                                        nop
                                    """.trimIndent()
                                )
                            }
                        }
                    }
                }
            }

            // 5c. Preserve selected Look across camera restarts (neutralize qxg.i())
            PixelCameraPatchUtils.replaceMethodBody(clazz, "i", "V", "return-void")
        }

        // 5d. Prevent Quick Control PagerState from restoring stale position 0 via rememberSaveable (qxj.smali)
        mutableClassDefByOrNull("Lqxj;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "a" }?.let { method ->
                val impl = method.implementation
                if (impl != null) {
                    val insns = impl.instructions.toList()
                    val saveIdx = insns.indexOfFirst { insn ->
                        val ref = (insn as? ReferenceInstruction)?.reference
                        ref is MethodReference && ref.definingClass == "Lcce;" && ref.name == "h"
                    }
                    if (saveIdx > 0) {
                        // Replace Lcce.h(...) call with direct Lbay(v2, 0f, v6) via remember (Lbya.g() / x())
                        // In smali_classes2/qxj.smali, v2=initialPage, v6=pageCount, v7=Composer, result into v2
                        val sgetIdx = insns.subList(0, saveIdx).indexOfLast { insn ->
                            val ref = (insn as? ReferenceInstruction)?.reference
                            ref is FieldReference && ref.definingClass == "Lbcd;" && ref.name == "a"
                        }
                        if (sgetIdx >= 0) {
                            method.removeInstructions(sgetIdx + 1, saveIdx - sgetIdx + 1)
                            method.addInstructionsWithLabels(
                                sgetIdx + 1,
                                """
                                    invoke-interface {v7}, Lbya;->g()Ljava/lang/Object;
                                    move-result-object v15
                                    sget-object v13, Lbxz;->a:Ljava/lang/Object;
                                    if-ne v15, v13, :cond_have_pager
                                    new-instance v15, Lbay;
                                    const/4 v14, 0x0
                                    invoke-direct {v15, v2, v14, v6}, Lbay;-><init>(IFLadrs;)V
                                    invoke-interface {v7, v15}, Lbya;->x(Ljava/lang/Object;)V
                                    :cond_have_pager
                                    move-object v2, v15
                                """.trimIndent()
                            )
                        }
                    }
                }
            }
        }

        // 5e. Fix Quick Access Looks slider position (qwv.m()) when Lqvj.e is forced true
        mutableClassDefByOrNull("Lqwv;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "m" }?.let { method ->
                val impl = method.implementation
                if (impl != null) {
                    val insns = impl.instructions.toList()
                    val eIdx = insns.indexOfFirst { insn ->
                        val ref = (insn as? ReferenceInstruction)?.reference
                        ref is FieldReference && ref.definingClass == "Lqvj;" && ref.name == "e"
                    }
                    if (eIdx >= 0 && eIdx + 2 < insns.size) {
                        // Remove iget-boolean v1, v0, Lqvj;->e, if-eqz v1, and goto :goto_0
                        method.removeInstructions(eIdx, 3)
                    }
                }
            }
        }

        // ── Ensure Kola and Look Enabled Flags on Lqvj; ──────────────────────────────
        mutableClassDefByOrNull("Lqvj;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "<init>" }?.let { method ->
                val smaliInit = """
                    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
                    iput p1, p0, Lqvj;->d:I
                    const/4 p2, 0x1
                    iput-boolean p2, p0, Lqvj;->e:Z
                    iput-boolean p3, p0, Lqvj;->f:Z
                    const/4 p4, 0x1
                    iput-boolean p4, p0, Lqvj;->g:Z
                    iput-boolean p5, p0, Lqvj;->h:Z
                    return-void
                """.trimIndent()
                PixelCameraPatchUtils.replaceMethodBody(clazz, "<init>", "V", smaliInit)
            }
        }

        // ── 6. Sauce Look descriptions (rfx.smali) ──────────────
        mutableClassDefByOrNull("Lrfx;")?.let { clazz ->
            // Fix method M throwing UnsupportedOperationException for Dijon, Buffalo, and Flat
            // CRITICAL: We MUST jump to goto_c (ddn.d description resolution) rather than NOPping out throw.
            // NOPping causes fallthrough into :cond_1c where move-object v5, v3 fails Android ART dex verification
            // with VerifyError: copy-reference v5<-v3 type=Conflict (because v3 is an int along this path).
            clazz.methods.firstOrNull { it.name == "M" }?.let { method ->
                val impl = method.implementation ?: return@let
                val uoeIdx = impl.instructions.indexOfFirst { ins ->
                    ins.opcode == Opcode.NEW_INSTANCE &&
                    (ins as? ReferenceInstruction)?.reference?.toString()?.contains("UnsupportedOperationException") == true
                }
                if (uoeIdx != -1) {
                    val throwIdx = impl.instructions.subList(uoeIdx, impl.instructions.size).indexOfFirst {
                        it.opcode == Opcode.THROW
                    }
                    if (throwIdx != -1) {
                        val absThrowIdx = uoeIdx + throwIdx
                        val gotoTargetIdx = impl.instructions.indexOfLast { ins ->
                            ins.opcode == Opcode.INVOKE_STATIC &&
                            (ins as? ReferenceInstruction)?.reference?.toString()?.contains("Lddn;->d(ILbya;)Ljava/lang/String;") == true
                        }
                        if (gotoTargetIdx != -1) {
                            val targetLabel = impl.newLabelForIndex(gotoTargetIdx)
                            impl.replaceInstruction(uoeIdx, BuilderInstruction31i(Opcode.CONST, 5, 0x7f130830))
                            impl.replaceInstruction(uoeIdx + 1, BuilderInstruction20t(Opcode.GOTO_16, targetLabel))
                            for (i in (uoeIdx + 2)..absThrowIdx) {
                                impl.replaceInstruction(i, BuilderInstruction10x(Opcode.NOP))
                            }
                        }
                    }
                }
            }
        }

        // ── 6b. Google Photos Sauce Metadata (qui.smali) ─────────────────────────────────
        mutableClassDefByOrNull("Lqui;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "e" && it.parameterTypes.size == 1 && it.parameterTypes[0] == "Lpcl;" }?.let { method ->
                val impl = method.implementation ?: return@let
                val checkCastIdx = impl.instructions.indexOfFirst { ins ->
                    ins.opcode == Opcode.CHECK_CAST &&
                    (ins as? ReferenceInstruction)?.reference?.toString()?.contains("Lqvj;") == true
                }
                if (checkCastIdx != -1) {
                    val oneReg = (impl.instructions[checkCastIdx] as? OneRegisterInstruction)?.registerA ?: 0
                    val hookSmali = """
                        invoke-static {v$oneReg}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEffectiveLookOrFallback(Lqvj;)Lqvj;
                        move-result-object v$oneReg
                    """.trimIndent()
                    try {
                        val instructions = hookSmali.toInstructions(method)
                        var insertPos = checkCastIdx + 1
                        for (ins in instructions) {
                            impl.addInstruction(insertPos++, ins)
                        }
                    } catch (_: Throwable) {}
                }
            }
        }

        // ── 7. Effective Look ID for Native Halide Processing (mla.smali) ────────────────
        mutableClassDefByOrNull("Lmtt;")?.let { clazz ->
            clazz.methods.single {
                it.name == "h" && it.returnType == "Lcom/google/googlex/gcam/BurstSpec;"
            }.let { method ->
                val impl = checkNotNull(method.implementation)
                val options = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString() ==
                        "Lmqj;->a()Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;"
                }
                check(options >= 0 && impl.instructions[options + 1].opcode == Opcode.MOVE_RESULT_OBJECT) {
                    "Unexpected still capture burst options in Lmtt;"
                }
                val hook = "invoke-static {v6, v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->shortenFrontPhotoBurst(Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;Lmqj;)V"
                impl.addInstruction(options + 2, hook.toInstructions(method).single())
            }
            clazz.methods.firstOrNull { it.name == "K" }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static {v15}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getShotParamsTomteType(I)I
                    move-result v15
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    val idx = impl.instructions.indexOfFirst {
                        it.opcode == com.android.tools.smali.dexlib2.Opcode.INVOKE_STATIC &&
                        (it as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString()?.contains("ShotParams_tomte_type_set") == true
                    }
                    if (idx != -1) {
                        var pos = idx
                        for (ins in instructions) {
                            impl.addInstruction(pos++, ins)
                        }
                    }
                } catch (_: Throwable) {}

                // Hook applyShotParamsDenoiseAndSharpen right before RETURN_OBJECT
                try {
                    val retIdx = impl.instructions.indexOfLast {
                        it.opcode == com.android.tools.smali.dexlib2.Opcode.RETURN_OBJECT
                    }
                    if (retIdx != -1) {
                        val oneReg = (impl.instructions[retIdx] as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA ?: 9
                        val retHookSmali = """
                            invoke-static {v$oneReg}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyShotParamsDenoiseAndSharpen(Lcom/google/googlex/gcam/ShotParams;)V
                        """.trimIndent()
                        val retInstructions = retHookSmali.toInstructions(method)
                        var rPos = retIdx
                        for (rIns in retInstructions) {
                            impl.addInstruction(rPos++, rIns)
                        }
                    }
                } catch (_: Throwable) {}

                // Hook camera facing in mtt.K (where Lvgr.m()Lvhd is invoked)
                try {
                    val mIdx = impl.instructions.indexOfFirst {
                        (it as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString()?.contains("Lvgr;->m()Lvhd;") == true
                    }
                    if (mIdx != -1 && mIdx + 1 < impl.instructions.size) {
                        val moveIns = impl.instructions[mIdx + 1]
                        val facingReg = (moveIns as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA ?: 13
                        val facingSmali = """
                            invoke-static {v$facingReg}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onCameraFacingChanged(Ljava/lang/Object;)V
                        """.trimIndent()
                        val facingInstructions = facingSmali.toInstructions(method)
                        var fPos = mIdx + 2
                        for (fIns in facingInstructions) {
                            impl.addInstruction(fPos++, fIns)
                        }
                    }
                } catch (_: Throwable) {}
            }

            // Hook mtt.q to intercept qwk TomteMetadata with effective fine-tuning
            clazz.methods.firstOrNull { it.name == "q" }?.let { method ->
                val impl = method.implementation ?: return@let
                val insList = impl.instructions.toList()
                for (i in insList.indices) {
                    val ins = insList[i]
                    val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                    if (ins.opcode == com.android.tools.smali.dexlib2.Opcode.CHECK_CAST && ref == "Lqwk;") {
                        val oneReg = (ins as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA ?: 8
                        val hookSmali = """
                            iget-object v11, v2, Lmwd;->G:Luec;
                            invoke-static {v$oneReg, v11}, ${looksHelper}->captureLookControls(Lqwk;Luec;)Lqwk;
                            move-result-object v$oneReg
                        """.trimIndent()
                        try {
                            val instructions = hookSmali.toInstructions(method)
                            var pos = i + 1
                            for (hIns in instructions) {
                                impl.addInstruction(pos++, hIns)
                            }
                        } catch (_: Throwable) {}
                        break
                    }
                }

                // Also hook TomteMetadata vectors at :goto_c for native Look capture (e.g. Pixel 10 Pro)
                hookTomteMetadataCalls(method, "->S([F)Lcom/google/googlex/gcam/FloatVector;")
            }
        }

        // ── 7b. Hook camera facing in jue (jue.g and jue.m) ─────────────────────────
        mutableClassDefByOrNull("Ljue;")?.let { clazz ->
            clazz.methods.filter { (it.name == "g" || it.name == "m") && it.parameterTypes.size == 1 && it.parameterTypes[0] == "Lvhd;" }.forEach { method ->
                val impl = method.implementation ?: return@forEach
                val facingHookSmali = """
                    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onCameraFacingChanged(Ljava/lang/Object;)V
                """.trimIndent()
                try {
                    val instructions = facingHookSmali.toInstructions(method)
                    var pos = 0
                    for (ins in instructions) {
                        impl.addInstruction(pos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // Also hook jii.is for frame listener metadata serialization
        mutableClassDefByOrNull("Ljii;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "is" }?.let { method ->
                hookTomteMetadataCalls(method, "P11MetadataSerializer;->a([F)")
            }
        }

        // ── 7b. Align SpecialTypesProvider Authority in ksa.smali / klh.smali for Cloned Package ──
        listOf("Lksa;", "Lklh;").forEach { classDesc ->
            mutableClassDefByOrNull(classDesc)?.let { clazz ->
                clazz.methods.firstOrNull { it.name == "<clinit>" }?.let { method ->
                    val impl = method.implementation ?: return@let
                    for (i in 0 until impl.instructions.size) {
                        val ins = impl.instructions[i]
                        if (ins.opcode == com.android.tools.smali.dexlib2.Opcode.CONST_STRING) {
                            val refStr = (ins as? com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction21c)?.reference?.toString()
                            if (refStr?.contains("SpecialTypesProvider") == true) {
                                val reg = (ins as com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction21c).registerA
                                val newIns = "const-string v$reg, \"com.google.android.GoogleCamera.morphe.specialtypes.SpecialTypesProvider\"".toInstructions(method).first()
                                impl.replaceInstruction(i, newIns)
                            }
                        }
                    }
                }
            }
        }

        // ── 8. Bypass Sauce Onboarding & Tutorials (isu, qlr, rmn) ──────────────────────
        for (onboardingClass in listOf("Lizl;", "Lqvw;", "Lrxh;")) {
            mutableClassDefByOrNull(onboardingClass)?.let { clazz ->
                PixelCameraPatchUtils.forceReturnVoid(clazz, "a")
            }
        }

        // ── 9. Save static Application Context in CameraApp.smali ────────────────────
        mutableClassDefByOrNull("Lcom/google/android/apps/camera/app/CameraApp;")?.let { clazz ->
            // Register Application Context in TomteInitHelper on onCreate()
            clazz.methods.firstOrNull { it.name == "onCreate" && it.parameterTypes.isEmpty() }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static/range {p0 .. p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setContext(Landroid/content/Context;)V
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var insertPos = 0
                    for (ins in instructions) {
                        impl.addInstruction(insertPos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 9b. Portrait controllers & look routing ──────────────────────────────────
        PixelCameraPatchUtils.replaceClassesFromDexResource(this, "PortraitControllers.dex")

        // ── 10. Hook klm feature flags via TomteInitHelper (Lasagna, Ark, Creator, Looks, Models) ─
        mutableClassDefByOrNull("Lksf;")?.let { clazz ->
            PixelCameraPatchUtils.hookKlmFlags(clazz)
            // Hook klm.a(Lkpr;)Lj$/util/Optional; for binned RAW dimension fallbacks (12MP photo saving fix)
            PixelCameraPatchUtils.hookKlmFlagA(clazz)
            // Hook klm.h(Lkps;)Ljava/lang/String; for pure-TFLite portrait models
            PixelCameraPatchUtils.hookKlmFlagH(clazz)
            // Hook klm.r(Lkps;)Lj$/util/Optional; for Boba Jelly ratios
            PixelCameraPatchUtils.hookKlmFlagR(clazz)
        }

        // ── 11. Hook Gallery Review/Launch Intents, Signature Checks & Custom Photo Viewer ─
        mutableClassDefByOrNull("Lhwb;")?.let { clazz ->
            PixelCameraPatchUtils.hookGalleryReviewIntent(clazz)
            PixelCameraPatchUtils.hookGalleryLaunchIntent(clazz)
        }
        mutableClassDefByOrNull("Lhpq;")?.let { clazz ->
            PixelCameraPatchUtils.hookGalleryReviewIntent(clazz)
            PixelCameraPatchUtils.hookGalleryLaunchIntent(clazz)
        }
        mutableClassDefByOrNull("Llys;")?.let { clazz ->
            PixelCameraPatchUtils.hookLysReviewMethod(clazz)
        }
        mutableClassDefByOrNull("Lcom/google/android/apps/camera/contentprovider/CameraContentProvider;")?.let { clazz ->
            PixelCameraPatchUtils.forceReturnVoid(clazz, "a")
        }
        mutableClassDefByOrNull("Lkso;")?.let { clazz ->
            PixelCameraPatchUtils.forceReturnTrue(clazz, "a")
        }
        PixelCameraPatchUtils.bypassPhotosSignatureAndAvailabilityChecks(this)

        // ── 12. Hook CameraActivity.onResume for Display Max Brightness & onCreate for Context ─────────────────
        mutableClassDefByOrNull("Lcom/google/android/apps/camera/activity/main/CameraActivity;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "onCreate" && it.parameterTypes == listOf("Landroid/os/Bundle;") }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static/range {p0 .. p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setContext(Landroid/content/Context;)V
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var insertPos = 0
                    for (ins in instructions) {
                        impl.addInstruction(insertPos++, ins)
                    }
                } catch (_: Throwable) {}
            }
            clazz.methods.firstOrNull { it.name == "onResume" && it.parameterTypes.isEmpty() }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static/range {p0 .. p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyScreenBrightness(Landroid/app/Activity;)V
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var insertPos = 0
                    for (ins in instructions) {
                        impl.addInstruction(insertPos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 13. Hook tcc.f(F)V for Display Max Brightness ───────────────────
        mutableClassDefByOrNull("Ltcc;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "f" && it.parameterTypes == listOf("F") }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterBrightness(F)F
                    move-result p1
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var insertPos = 0
                    for (ins in instructions) {
                        impl.addInstruction(insertPos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 14. Hook rds.j to immediately update brightness when toggle changes ───────
        mutableClassDefByOrNull("Lrds;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "j" && it.parameterTypes == listOf("Ljava/lang/String;", "Z") }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onSharedPrefChanged(Ljava/lang/String;Z)V
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var insertPos = 0
                    for (ins in instructions) {
                        impl.addInstruction(insertPos++, ins)
                    }
                } catch (_: Throwable) {}
            }

            // Use the existing DNG format values for both managed switch layouts.
            val rawFormatKey = """
                const-string v0, "pref_camera_raw_compression_key"
                invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v0
                if-eqz v0, :stock
            """.trimIndent()
            val setFormat = clazz.methods.single { it.name == "j" && it.parameterTypes == listOf("Ljava/lang/String;", "Z") }
            setFormat.addInstructionsWithLabels(
                0,
                rawFormatKey + "\n" + """
                    invoke-static {p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setUncompressedRaw(Z)V
                    return-void
                """.trimIndent(),
                ExternalLabel("stock", checkNotNull(setFormat.implementation).instructions.first())
            )
            val getFormat = clazz.methods.single { it.name == "k" && it.parameterTypes == listOf("Ljava/lang/String;") }
            getFormat.addInstructionsWithLabels(
                0,
                rawFormatKey + "\n" + """
                    const/4 v0, 0x1
                    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterCompressDng(Z)Z
                    move-result v0
                    xor-int/lit8 v0, v0, 0x1
                    return v0
                """.trimIndent(),
                ExternalLabel("stock", checkNotNull(getFormat.implementation).instructions.first())
            )
        }

        mutableClassDefByOrNull("Lpyp;")?.let { clazz ->
            for (method in clazz.methods) {
                val impl = method.implementation ?: continue
                val call = impl.instructions.indexOfFirst {
                    val reference = (it as? ReferenceInstruction)?.reference as? MethodReference
                    reference?.definingClass == "Lcom/google/googlex/gcam/GcamModuleJNI;" &&
                        reference.name == "ShotParams_compress_merged_dng_set"
                }
                if (call < 0) continue
                val register = (impl.instructions[call] as FiveRegisterInstruction).registerF
                val hook = """
                    invoke-static {v${register}}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterCompressDng(Z)Z
                    move-result v${register}
                """.trimIndent()
                hook.toInstructions(method).forEachIndexed { offset, instruction ->
                    impl.addInstruction(call + offset, instruction)
                }
            }
        }

        // ── 15. Hook CameraGm3SettingsActivity.onResume for Display Max Brightness ───
        mutableClassDefByOrNull("Lcom/google/android/apps/camera/settings/activity/CameraGm3SettingsActivity;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "onResume" && it.parameterTypes.isEmpty() }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static/range {p0 .. p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyScreenBrightness(Landroid/app/Activity;)V
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var insertPos = 0
                    for (ins in instructions) {
                        impl.addInstruction(insertPos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 16. Preserve msr / mjy stock bytecode (Eliminates ART VerifyError [0xA] Conflict on Android 17 / Pixel 10) ─────
        // Film grain initialization and runtime grain toggling are handled exclusively in ndf.a (Section 17)
        // via TomteInitHelper.applyTomteImageFinalizer. msr.a() must NOT be mutated to preserve exact ART
        // register verification state and eliminate any VerifyError [0xA] non-reference type Conflict on Android 17/targetSdk 37.

        // ── 17. Initialize native Tomte grain before the stock image finalizer ──
        (mutableClassDefByOrNull("Lndf;") ?: mutableClassDefByOrNull("Lmuh;"))?.let { clazz ->
            clazz.methods.firstOrNull {
                it.name == "a" &&
                it.parameterTypes.size == 2 &&
                it.parameterTypes[0].contains("InterleavedWriteViewU8") &&
                it.parameterTypes[1].contains("ShotMetadata")
            }?.let { method ->
                val impl = method.implementation ?: return@let

                // Hook processInterleavedImage at method entry for captured photo grading
                val procHookSmali = """
                    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processInterleavedImage(Lcom/google/googlex/gcam/InterleavedWriteViewU8;Lcom/google/googlex/gcam/ShotMetadata;)V
                """.trimIndent()
                try {
                    val pInstructions = procHookSmali.toInstructions(method)
                    var pPos = 0
                    for (pIns in pInstructions) {
                        impl.addInstruction(pPos++, pIns)
                    }
                } catch (_: Throwable) {}

                val finalizerIdx = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString()?.contains("applyTomteImageFinalizer") == true
                }
                if (finalizerIdx != -1) {
                    val gcamAIdx = impl.instructions.subList(0, finalizerIdx).indexOfLast {
                        (it as? ReferenceInstruction)?.reference?.toString()?.contains("Lcom/google/googlex/gcam/Gcam;->a(Lcom/google/googlex/gcam/Gcam;)J") == true
                    }
                    if (gcamAIdx != -1) {
                        val oneReg = (impl.instructions.getOrNull(gcamAIdx + 1) as? OneRegisterInstruction)?.registerA ?: 3
                        val oneRegHigh = oneReg + 1
                        val hookSmali = """
                            invoke-static {v$oneReg, v$oneRegHigh}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->initTomteGrain(J)V
                        """.trimIndent()
                        try {
                            val instructions = hookSmali.toInstructions(method)
                            var pos = gcamAIdx + 2
                            for (ins in instructions) {
                                impl.addInstruction(pos++, ins)
                            }
                        } catch (_: Throwable) {}
                    }
                }
            }
        }

        // ── 17b. Hook rop.S(Lmwt;Lmur;)V for YuvImage / HardwareBuffer grading (Front Camera) ──
        mutableClassDefByOrNull("Lrop;")?.let { clazz ->
            clazz.methods.firstOrNull {
                it.name == "S" &&
                it.parameterTypes.size == 2 &&
                it.parameterTypes[0] == "Lmwt;"
            }?.let { method ->
                val impl = method.implementation ?: return@let
                val yuvHookSmali = """
                    iget-object v0, p1, Lmwt;->d:Lcom/google/googlex/gcam/ShotMetadata;
                    iget-object v1, p1, Lmwt;->u:Luec;
                    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->attachCaptureLook(Lcom/google/googlex/gcam/ShotMetadata;Luec;)V
                    iget-object v0, p1, Lmwt;->a:Lcom/google/googlex/gcam/InterleavedImageU8;
                    if-nez v0, :cond_after_yuv_grade
                    iget-object v0, p1, Lmwt;->b:Lcom/google/googlex/gcam/YuvImage;
                    if-eqz v0, :cond_chk_hw_grade
                    iget-object v1, p1, Lmwt;->d:Lcom/google/googlex/gcam/ShotMetadata;
                    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processYuvImage(Lcom/google/googlex/gcam/YuvImage;Lcom/google/googlex/gcam/ShotMetadata;)V
                    goto :cond_after_yuv_grade
                    :cond_chk_hw_grade
                    iget-object v0, p1, Lmwt;->c:Landroid/hardware/HardwareBuffer;
                    if-eqz v0, :cond_after_yuv_grade
                    iget-object v1, p1, Lmwt;->d:Lcom/google/googlex/gcam/ShotMetadata;
                    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processHardwareBuffer(Landroid/hardware/HardwareBuffer;Lcom/google/googlex/gcam/ShotMetadata;)V
                    :cond_after_yuv_grade
                    const/4 v0, 0x0
                """.trimIndent()
                try {
                    method.addInstructionsWithLabels(0, yuvHookSmali)
                } catch (_: Throwable) {}
            }
        }

        // ── 18. Hook sof.P(Ltbp;)V for Camera mode tracking in TomteInitHelper ────────
        mutableClassDefByOrNull("Lsof;")?.let { clazz ->
            clazz.methods.firstOrNull {
                it.name == "P" &&
                it.parameterTypes.size == 1 &&
                it.parameterTypes[0] == "Ltbp;" &&
                it.returnType == "V"
            }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onModeChanged(Ljava/lang/Object;)V
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var pos = 0
                    for (ins in instructions) {
                        impl.addInstruction(pos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 19. Hook mqs / mia for TomteGrain unconditional startup initialization ─
        (mutableClassDefByOrNull("Lmqs;") ?: mutableClassDefByOrNull("Lmia;"))?.let { clazz ->
            clazz.methods.firstOrNull {
                it.name == "a" &&
                (it.returnType == "Liuv;" || it.returnType == "Litv;")
            }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    const/4 v0, 0x1
                    iput-boolean v0, p0, ${clazz.type}->f:Z
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var pos = 0
                    for (ins in instructions) {
                        impl.addInstruction(pos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 20. Hook Lpbe; for In-App JPEG Quality & Spatial Noise Reduction ──
        mutableClassDefByOrNull("Lpbe;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "a" && it.returnType == "Ljava/lang/Object;" }?.let { method ->
                val impl = method.implementation ?: return@let
                // 20a. CaptureRequest.JPEG_QUALITY hook
                val jpegIdx = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString()?.contains("CaptureRequest;->JPEG_QUALITY") == true
                }
                if (jpegIdx != -1 && jpegIdx + 1 < impl.instructions.size) {
                    val hookSmali = """
                        invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getJpegQuality()I
                        move-result v0
                    """.trimIndent()
                    try {
                        val insList = hookSmali.toInstructions(method)
                        impl.replaceInstruction(jpegIdx + 1, insList[0])
                        impl.addInstruction(jpegIdx + 2, insList[1])
                    } catch (_: Throwable) {}
                }

                // 20b. CaptureRequest.NOISE_REDUCTION_MODE hook
                val noiseIdx = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString()?.contains("CaptureRequest;->NOISE_REDUCTION_MODE") == true
                }
                if (noiseIdx != -1 && noiseIdx + 1 < impl.instructions.size) {
                    val hookSmali = """
                        invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getNoiseReductionMode()I
                        move-result v0
                    """.trimIndent()
                    try {
                        val insList = hookSmali.toInstructions(method)
                        impl.replaceInstruction(noiseIdx + 1, insList[0])
                        impl.addInstruction(noiseIdx + 2, insList[1])
                    } catch (_: Throwable) {}
                }
            }
        }

        // ── 21. Hook JpgEncodeOptions for native Gcam JPEG quality override ──
        mutableClassDefByOrNull("Lcom/google/googlex/gcam/JpgEncodeOptions;")?.let { clazz ->
            // 21a. In <init>()V, invoke TomteInitHelper.getJpegQuality() and call b(I)
            clazz.methods.firstOrNull { it.name == "<init>" && it.parameterTypes.isEmpty() }?.let { method ->
                val impl = method.implementation ?: return@let
                val returnIdx = impl.instructions.indexOfLast { it.opcode == Opcode.RETURN_VOID }
                if (returnIdx != -1) {
                    val hookSmali = """
                        invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getJpegQuality()I
                        move-result v2
                        invoke-virtual {p0, v2}, Lcom/google/googlex/gcam/JpgEncodeOptions;->b(I)V
                    """.trimIndent()
                    try {
                        val insList = hookSmali.toInstructions(method)
                        var pos = returnIdx
                        for (ins in insList) {
                            impl.addInstruction(pos++, ins)
                        }
                    } catch (_: Throwable) {}
                }
            }

            // 21b. In b(I)V, force argument p1 to TomteInitHelper.getJpegQuality()
            clazz.methods.firstOrNull { it.name == "b" && it.parameterTypes == listOf("I") }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getJpegQuality()I
                    move-result p1
                """.trimIndent()
                try {
                    val insList = hookSmali.toInstructions(method)
                    var pos = 0
                    for (ins in insList) {
                        impl.addInstruction(pos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 22. Hook Laaei; for Gcam HDR+ NoiseModel tuning ──
        mutableClassDefByOrNull("Laaei;")?.let { clazz ->
            clazz.methods.firstOrNull { it.returnType == "Lcom/google/googlex/gcam/FrameMetadata;" }?.let { method ->
                val impl = method.implementation ?: return@let
                val cCallIndices = impl.instructions.mapIndexedNotNull { idx, ins ->
                    if ((ins as? ReferenceInstruction)?.reference?.toString() == "Lcom/google/googlex/gcam/FloatVector;->c(F)V") idx else null
                }
                for (idx in cCallIndices.reversed()) {
                    val ins = impl.instructions[idx] as? FiveRegisterInstruction
                    val reg = ins?.registerD ?: 4
                    val hookSmali = """
                        invoke-static {v$reg}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterNoiseScale(F)F
                        move-result v$reg
                    """.trimIndent()
                    try {
                        val insList = hookSmali.toInstructions(method)
                        var pos = idx
                        for (hookIns in insList) {
                            impl.addInstruction(pos++, hookIns)
                        }
                    } catch (_: Throwable) {}
                }
            }
        }

        // Route Photo, Portrait and Night Sight through the VFE renderer even
        // when the corresponding provider has no stock effects enabled.
        mutableClassDefByOrNull("Lmjt;")?.let { clazz ->
            val method = clazz.methods.single { it.name == "b" && it.returnType == "Lthd;" }
            val impl = checkNotNull(method.implementation)
            val bypasses = impl.instructions.mapIndexedNotNull { index, instruction ->
                if ((instruction as? ReferenceInstruction)?.reference?.toString() == "Lthd;->a:Lthd;") index else null
            }
            check(bypasses.size == 3) { "Unexpected VFE configuration in mjt.b()" }
            for (index in bypasses.take(2).asReversed()) {
                val config = """
                    invoke-static {v0, p0}, Lthd;->d(Ljava/util/Set;Lksf;)Lthd;
                    move-result-object p0
                """.trimIndent().toInstructions(method)
                impl.replaceInstruction(index, config[0])
                impl.addInstruction(index + 1, config[1])
            }
        }

        // Keep the timestamp detail rows synced with the master switch.
        mutableClassDefByOrNull("Landroidx/preference/Preference;")?.let { clazz ->
            val method = clazz.methods.single { it.name == "Y" && it.parameterTypes == listOf("Z") }
            method.addInstructionsWithLabels(
                0,
                """
                    iget-object v0, p0, Landroidx/preference/Preference;->h:Ljava/lang/String;
                    invoke-static {p0, v0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateTimestampVisibility(Landroidx/preference/Preference;Ljava/lang/String;Z)V
                """.trimIndent()
            )
        }

        // Finish and stamp the still pixels before encoding, using the shot metadata.
        mutableClassDefByOrNull("Lmut;")?.let { clazz ->
            val method = clazz.methods.single { it.name == "b" && it.parameterTypes.firstOrNull() == "Lmus;" }
            val impl = checkNotNull(method.implementation)
            val encoders = mapOf(
                "Lcom/google/googlex/gcam/imageio/JpgHelper;->encodeRgbToJpegAsByteArrayImpl(JJIFFFI)[B" to """
                    move-object/from16 v1, p2
                    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processJpegRgbCapture(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/ShotMetadata;)V
                """.trimIndent(),
                "Lcom/google/googlex/gcam/imageio/JpgHelper;->b(Lcom/google/googlex/gcam/YuvReadView;Lcom/google/googlex/gcam/JpgEncodeOptions;Lzzo;FFFI)Lyia;" to """
                    move-object/from16 v8, p2
                    invoke-static {v0, v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->processJpegYuvCapture(Lcom/google/googlex/gcam/YuvReadView;Lcom/google/googlex/gcam/ShotMetadata;)V
                """.trimIndent(),
            )
            val calls = impl.instructions.mapIndexedNotNull { index, instruction ->
                val reference = (instruction as? ReferenceInstruction)?.reference?.toString()
                encoders[reference]?.let { index to it }
            }
            check(calls.size == encoders.size) { "Unexpected capture JPEG encoders in mut.b()" }
            for ((index, hook) in calls.asReversed()) {
                hook.toInstructions(method).forEachIndexed { offset, instruction ->
                    impl.addInstruction(index + offset, instruction)
                }
            }
        }

        // Preserve the async RGB finisher's read-only HardwareBuffer lock.
        mutableClassDefByOrNull("Lmwx;")?.let { clazz ->
            val method = clazz.methods.single { it.name == "run" }
            val impl = checkNotNull(method.implementation)
            val call = impl.instructions.indexOfFirst {
                (it as? ReferenceInstruction)?.reference?.toString() ==
                    "Lcom/google/googlex/gcam/imageio/JpgHelper;->a(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/JpgEncodeOptions;Lzzo;)Lyia;"
            }
            check(call >= 0 && impl.instructions[call + 1].opcode == Opcode.MOVE_RESULT_OBJECT) {
                "Unexpected RGB encoder in mwx.run()"
            }
            val invoke = """
                move-object v3, v10
                move-object v4, v7
                move-object v5, v11
                invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->encodeCaptureRgbJpeg(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/InterleavedWriteViewU8;Lcom/google/googlex/gcam/LockedHardwareBuffer;Lcom/google/googlex/gcam/JpgEncodeOptions;Lzzo;Lcom/google/googlex/gcam/ShotMetadata;)Lyia;
                move-result-object v1
                const/4 v3, 0x1
                const/4 v4, 0x0
            """.trimIndent().toInstructions(method)
            impl.replaceInstruction(call, invoke[0])
            impl.replaceInstruction(call + 1, invoke[1])
            for (offset in 2 until invoke.size) {
                impl.addInstruction(call + offset, invoke[offset])
            }
        }

        // Grade the composited viewfinder frame in a separate GPU buffer.
        val flinger = "Lcom/google/android/apps/camera/viewfindereffects/bufferflinger/SurfaceControlBufferFlinger;"
        mutableClassDefByOrNull(flinger)?.let { clazz ->
            val method = clazz.methods.single { it.name == "d" && it.parameterTypes.firstOrNull() == "Landroid/hardware/HardwareBuffer;" }
            val impl = checkNotNull(method.implementation)
            val display = impl.instructions.indexOfFirst {
                val ref = (it as? ReferenceInstruction)?.reference as? MethodReference
                ref?.definingClass == flinger && ref.name == "nativeDisplayBuffer"
            }
            check(display >= 0 && impl.instructions[display + 1].opcode == Opcode.MOVE_RESULT)
            val finish = impl.instructions.drop(display + 2).first { it.opcode == Opcode.MONITOR_EXIT }
            val release = """
                move-object/from16 v1, p1
                invoke-static {v4, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->closeGradedPreview(Landroid/hardware/HardwareBuffer;Landroid/hardware/HardwareBuffer;)V
            """.trimIndent().toInstructions(method)
            release.forEachIndexed { offset, instruction -> impl.addInstruction(display + 2 + offset, instruction) }
            method.addInstructionsWithLabels(
                display,
                """
                    invoke-static {v4, v14, v2, v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->gradePreview(Landroid/hardware/HardwareBuffer;IJ)Landroid/hardware/HardwareBuffer;
                    move-result-object v4
                    if-nez v4, :submit_preview
                    const/4 v0, 0x0
                    goto :finish_preview
                    :submit_preview
                    nop
                """.trimIndent(),
                ExternalLabel("finish_preview", finish)
            )
        }

        // ── 26-28. Timelapse (Cheetah) VFE presentation overrides removed ──
        // Note: rva, rvq, and ozw are internal Timelapse Mode ("Cheetah") classes.
        // Forcing VFE presentation in rva.m causes a fatal crash (xum.E on null this.as).
        // Camera Looks operates in photo/capture modes and does not touch Timelapse.

        // ── 29. Sync Looks fine-tuning without routing its tone sliders to Dual EV ──
        mutableClassDefByOrNull("Lqwh;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "l" && it.parameterTypes == listOf("I", "F", "Z") }?.let { method ->
                val impl = method.implementation ?: return@let
                val sync = "invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateToneFineTuning(IF)V"
                impl.addInstruction(0, sync.toInstructions(method).single())
            }

            // 29b. Hook qwh.i(IFZ)V for Color fine tuning (Vibrance, Tint, Warmth)
            for (mName in listOf("i")) {
                clazz.methods.firstOrNull { it.name == mName && it.parameterTypes == listOf("I", "F", "Z") }?.let { method ->
                    val impl = method.implementation ?: return@let
                    val hookSmali = """
                        invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateColorFineTuning(IF)V
                    """.trimIndent()
                    try {
                        val instructions = hookSmali.toInstructions(method)
                        var insertPos = 0
                        for (ins in instructions) {
                            impl.addInstruction(insertPos++, ins)
                        }
                    } catch (_: Throwable) {}
                }
            }

            // 29bb. Hook qwh.j(IFZ)V for Detail fine tuning (Sharpness, Grain)
            clazz.methods.firstOrNull { it.name == "j" && it.parameterTypes == listOf("I", "F", "Z") }?.let { method ->
                val impl = method.implementation ?: return@let
                val hookSmali = """
                    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updateDetailFineTuning(IF)V
                """.trimIndent()
                try {
                    val instructions = hookSmali.toInstructions(method)
                    var insertPos = 0
                    for (ins in instructions) {
                        impl.addInstruction(insertPos++, ins)
                    }
                } catch (_: Throwable) {}
            }
        }

        // ── 29c. Hook Lizt;->onClick(Landroid/view/View;)V to reset fine-tuning on "Reset All" ──
        mutableClassDefByOrNull("Lizt;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "onClick" && it.parameterTypes == listOf("Landroid/view/View;") }?.let { method ->
                val impl = method.implementation ?: return@let
                val insList = impl.instructions.toList()
                for (i in insList.indices) {
                    val ins = insList[i]
                    val ref = (ins as? ReferenceInstruction)?.reference?.toString() ?: ""
                    if (ins.opcode == Opcode.CHECK_CAST && ref == "Lobp;") {
                        val prevIdx = if (i > 0 && insList[i - 1].opcode == Opcode.IGET_OBJECT) i - 1 else i
                        val hookSmali = """
                            invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resetFineTuning()V
                        """.trimIndent()
                        try {
                            val instructions = hookSmali.toInstructions(method)
                            var insertPos = prevIdx
                            for (hookIns in instructions) {
                                impl.addInstruction(insertPos++, hookIns)
                            }
                        } catch (t: Throwable) {
                            println("Failed to hook izt.onClick: ${'$'}{t.message}")
                        }
                        break
                    }
                }
            }
        }

        // ── 30. Hook ListPreference.o(Ljava/lang/String;)V to restart camera on Noise/Sharpness change in Settings ──
        mutableClassDefByOrNull("Landroidx/preference/ListPreference;")?.let { clazz ->
            val smali = """
                iget-object v0, p0, Landroidx/preference/ListPreference;->i:Ljava/lang/String;
                if-eqz v0, :cond_initial_load
                invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
                move-result v0
                if-nez v0, :cond_done
                iput-object p1, p0, Landroidx/preference/ListPreference;->i:Ljava/lang/String;
                const/4 v0, 0x1
                iput-boolean v0, p0, Landroidx/preference/ListPreference;->E:Z
                invoke-virtual {p0, p1}, Landroidx/preference/Preference;->ab(Ljava/lang/String;)V
                invoke-virtual {p0}, Landroidx/preference/Preference;->d()V
                iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;
                if-eqz v0, :cond_done
                const-string v1, "pref_gallery_package_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v1
                if-eqz v1, :cond_not_gallery_pref
                invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updatePhotoViewerSummary(Landroidx/preference/ListPreference;Ljava/lang/String;)V
                return-void
                :cond_not_gallery_pref
                const-string v1, "pref_camera_noise_reduction_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v1
                if-nez v1, :cond_restart_tuning
                const-string v1, "pref_camera_sharpness_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v0
                if-nez v0, :cond_restart_tuning
                iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;
                const-string v1, "pref_video_sharpness_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v1
                if-nez v1, :cond_restart_tuning
                const-string v1, "pref_video_noise_reduction_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v1
                if-nez v1, :cond_restart_tuning
                const-string v1, "pref_video_bitrate_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v1
                if-nez v1, :cond_restart_tuning
                const-string v1, "pref_video_stabilization_mode_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v0
                if-eqz v0, :cond_done
                :cond_restart_tuning
                iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;
                invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setPrefEntry(Ljava/lang/String;Ljava/lang/String;)V
                invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->restartCameraForTuning()V
                :cond_done
                return-void
                :cond_initial_load
                iput-object p1, p0, Landroidx/preference/ListPreference;->i:Ljava/lang/String;
                const/4 v0, 0x1
                iput-boolean v0, p0, Landroidx/preference/ListPreference;->E:Z
                invoke-virtual {p0, p1}, Landroidx/preference/Preference;->ab(Ljava/lang/String;)V
                invoke-virtual {p0}, Landroidx/preference/Preference;->d()V
                iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;
                const-string v1, "pref_gallery_package_key"
                invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v1
                if-eqz v1, :cond_done
                invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->updatePhotoViewerSummary(Landroidx/preference/ListPreference;Ljava/lang/String;)V
                return-void
            """.trimIndent()
            PixelCameraPatchUtils.replaceMethodBody(clazz, "o", "V", smali)
        }

        // ── 31. Hook Lrfl; to directly filter out Pro preferences in GM3 settings ──
        mutableClassDefByOrNull("Lrfl;")?.let { clazz ->
            clazz.methods.firstOrNull {
                it.name == "an" && it.parameterTypes == listOf("Landroidx/preference/Preference;")
            }?.let { method ->
                val impl = method.implementation ?: return@let
                val cast = impl.instructions.indexOfFirst {
                    it.opcode == Opcode.CHECK_CAST && (it as? ReferenceInstruction)?.reference?.toString() ==
                        "Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;"
                }
                check(cast >= 0) { "Unexpected option dialog in Lrfl;" }
                val hook = "invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->loadOptionDescriptions(Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;)V"
                impl.addInstruction(cast + 1, hook.toInstructions(method).single())
            }
            clazz.methods.firstOrNull { it.name == "ar" }?.let { method ->
                val impl = method.implementation ?: return@let
                val awIdx = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString()?.contains("Lrfl;->aw()V") == true
                }
                if (awIdx != -1) {
                    val hookSmali = "invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterProPreferences(Ljava/lang/Object;)V"
                    try {
                        val ins = hookSmali.toInstructions(method).firstOrNull()
                        if (ins != null) {
                            impl.addInstruction(awIdx, ins)
                        }
                    } catch (_: Throwable) {}
                }
            }
        }

        // ── 32. Hook Lth; before CaptureRequest.Builder.build() to apply Video ISP settings ──
        mutableClassDefByOrNull("Lth;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "a" }?.let { method ->
                val impl = method.implementation ?: return@let
                val buildIdx = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString()?.contains("CaptureRequest\$Builder;->build()") == true
                }
                if (buildIdx != -1) {
                    val hookSmali = "invoke-static {v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest\$Builder;)V"
                    try {
                        val ins = hookSmali.toInstructions(method).firstOrNull()
                        if (ins != null) {
                            impl.addInstruction(buildIdx, ins)
                        }
                    } catch (_: Throwable) {}
                }
            }
        }

        // ── 33. Hook Ljai;->a before Lvag;->c(Ljava/util/Set;)V to inject Video ISP session parameters ──
        mutableClassDefByOrNull("Ljai;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "a" }?.let { method ->
                val impl = method.implementation ?: return@let
                val cIdx = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString()?.contains("Lvag;->c(Ljava/util/Set;)V") == true
                }
                if (cIdx != -1) {
                    val hookSmali = "invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->injectVideoIspParameters(Ljava/util/Set;)V"
                    try {
                        val ins = hookSmali.toInstructions(method).firstOrNull()
                        if (ins != null) {
                            impl.addInstruction(cIdx, ins)
                        }
                    } catch (_: Throwable) {}
                }
            }
        }

        val classicSelfieMethod = "tomteClassicZsl"
        val captureFactory = checkNotNull(mutableClassDefByOrNull("Ljvk;"))
        val stockZslFactory = captureFactory.methods.single {
            it.name == "e" && it.parameterTypes == listOf("Ljava/util/Set;", "Lpkg;")
        }
        val classicZslFactory = MutableMethod(ImmutableMethod(
            captureFactory.type, classicSelfieMethod, stockZslFactory.parameters, stockZslFactory.returnType,
            stockZslFactory.accessFlags, stockZslFactory.annotations, stockZslFactory.hiddenApiRestrictions,
            stockZslFactory.implementation
        ))
        val classicImpl = checkNotNull(classicZslFactory.implementation)
        val createClassic = classicImpl.instructions.indexOfFirst {
            (it as? ReferenceInstruction)?.reference?.toString() == "Lpxr;->b()Lacea;"
        }
        check(createClassic >= 4) { "Unexpected classic ZSL factory in Ljvk;" }
        repeat(createClassic - 4) { classicImpl.removeInstruction(0) }
        captureFactory.methods.add(classicZslFactory)

        val captureSelector = checkNotNull(mutableClassDefByOrNull("Lpjs;"))
        captureSelector.fields.add(MutableField(ImmutableField(
            captureSelector.type, "tomteHasBufferedSelfies", "Z", AccessFlags.PUBLIC.value, null, null, null
        )))
        val photoGraph = checkNotNull(mutableClassDefByOrNull("Lplw;")).methods.single {
            it.name == "a" && it.parameterTypes.isEmpty() && it.returnType == "Ljava/lang/Object;"
        }
        val graphImpl = checkNotNull(photoGraph.implementation)
        val burst = graphImpl.instructions.indexOfFirst {
            (it as? ReferenceInstruction)?.reference?.toString() == "Lpwq;->a(Lpsy;Lpuy;Lqex;)Lpwp;"
        }
        val zsl = graphImpl.instructions.indexOfFirst {
            (it as? ReferenceInstruction)?.reference?.toString() == "Ljvk;->e(Ljava/util/Set;Lpkg;)Lpkg;"
        }
        check(zsl >= 0 && burst > zsl && graphImpl.instructions[burst + 1].opcode == Opcode.MOVE_RESULT_OBJECT) {
            "Unexpected Photo capture command construction in Lplw;"
        }
        photoGraph.removeInstructions(burst, 2)
        photoGraph.removeInstructions(zsl, 2)
        """
            invoke-virtual {v2, v15, v9, v4}, Lpwq;->a(Lpsy;Lpuy;Lqex;)Lpwp;
            move-result-object v4
            invoke-virtual {v3, v0, v6}, Ljvk;->e(Ljava/util/Set;Lpkg;)Lpkg;
            move-result-object v6
            invoke-virtual {v3, v0, v4}, Ljvk;->$classicSelfieMethod(Ljava/util/Set;Lpkg;)Lpkg;
            move-result-object v0
            invoke-static {v6, v0}, Lcom/google/android/patch/cameralooks/TomteFrontPhotoZsl;->wrap(Lpkg;Lpkg;)Lpkg;
            move-result-object v0
        """.trimIndent().toInstructions(photoGraph).forEachIndexed { offset, instruction ->
            graphImpl.addInstruction(zsl + offset, instruction)
        }
        val selectorConstructor = graphImpl.instructions.indexOfFirst {
            (it as? ReferenceInstruction)?.reference?.toString() ==
                "Lpjs;-><init>(Lurt;Lpkg;Lpkg;Lpkg;Lpkg;Lpkg;Lpkg;)V"
        }
        check(selectorConstructor >= 0) { "Missing Photo capture selector in Lplw;" }
        """
            const/4 v5, 0x1
            iput-boolean v5, v3, Lpjs;->tomteHasBufferedSelfies:Z
        """.trimIndent().toInstructions(photoGraph).forEachIndexed { offset, instruction ->
            graphImpl.addInstruction(selectorConstructor + 1 + offset, instruction)
        }

        // Other capture graphs retain the native post-shutter HDR+ selfie burst.
        captureSelector.methods.single {
            it.name == "e" && it.parameterTypes == listOf("Ljava/lang/Object;")
        }.let { method ->
            val impl = checkNotNull(method.implementation)
            val selector = impl.instructions.indexOfFirst {
                (it as? ReferenceInstruction)?.reference?.toString() == "Lpfl;->ordinal()I"
            }
            check(selector >= 0) { "Unexpected Photo capture mode selection in Lpjs;" }
            val hook = """
                iget-boolean v0, p0, Lpjs;->tomteHasBufferedSelfies:Z
                if-nez v0, :stock_selection
                iget-object v0, p0, Lpjs;->d:Lpkg;
                invoke-static {p1, v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->selectFrontPhotoCapture(Lpfl;Lpkg;)Lpfl;
                move-result-object p1
            """.trimIndent()
            method.addInstructionsWithLabels(selector, hook, ExternalLabel("stock_selection", impl.instructions[selector]))
        }

        // Resolve a supported 60 fps capture range before creating the video session.
        mutableClassDefByOrNull("Ljbw;")?.methods?.firstOrNull {
            it.name == "a" && it.returnType == "Ljfz;" && it.parameterTypes.isEmpty()
        }?.let { method ->
            val impl = method.implementation ?: return@let
            val constructor = impl.instructions.indexOfFirst {
                (it as? ReferenceInstruction)?.reference?.toString() ==
                    "Ljfm;-><init>(Landroid/util/Range;Lyia;Z)V"
            }
            val first = constructor - 3
            check(first >= 0 && impl.instructions[first].opcode == Opcode.NEW_INSTANCE &&
                (impl.instructions[first + 1] as? ReferenceInstruction)?.reference?.toString() ==
                    "Lusv;->b()Landroid/util/Range;") {
                "Unexpected fixed video frame-rate configuration in Ljbw;"
            }
            val hook = """
                invoke-virtual {v3}, Lusv;->b()Landroid/util/Range;
                move-result-object v5
                move-object/from16 v4, v39
                invoke-static {v3, v5, v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolveFixed60FpsRange(Lusv;Landroid/util/Range;Lvhe;)Landroid/util/Range;
                move-result-object v5
                new-instance v4, Ljfm;
                invoke-direct {v4, v5, v1, v2}, Ljfm;-><init>(Landroid/util/Range;Lyia;Z)V
            """.trimIndent().toInstructions(method)
            for (offset in 0..3) impl.replaceInstruction(first + offset, hook[offset])
            for (offset in 4 until hook.size) impl.addInstruction(first + offset, hook[offset])

            val previewHook = """
                move-object/from16 v4, v39
                invoke-static {v3, v1, v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolve60FpsPreviewRange(Lusv;Landroid/util/Range;Lvhe;)Landroid/util/Range;
                move-result-object v1
            """.trimIndent()
            // Keep the session and recording ranges fixed.
            val store = impl.instructions.indexOfFirst {
                (it as? ReferenceInstruction)?.reference?.toString() == "Ljfy;->o:Landroid/util/Range;"
            }
            check(store >= 0) { "Unexpected video preview frame-rate field in Ljbw;" }
            previewHook.toInstructions(method).forEachIndexed { offset, instruction ->
                impl.addInstruction(store + offset, instruction)
            }
        }

        // ── 34. Hook Ljhh; dynamic noise reduction listener to filter mode ──
        mutableClassDefByOrNull("Ljhh;")?.let { clazz ->
            for (method in clazz.methods) {
                val impl = method.implementation ?: continue
                val nrIdx = impl.instructions.indexOfFirst {
                    (it as? ReferenceInstruction)?.reference?.toString()?.contains("NOISE_REDUCTION_MODE") == true
                }
                if (nrIdx != -1) {
                    try {
                        val insList = """
                            invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterVideoNoiseReductionMode(I)I
                            move-result v1
                        """.trimIndent().toInstructions(method)
                        for ((offset, ins) in insList.withIndex()) {
                            impl.addInstruction(nrIdx + offset, ins)
                        }
                    } catch (_: Throwable) {}
                    break
                }
            }
        }

        // Apply the selected bitrate after frame rate and stock QP are set.
        mutableClassDefByOrNull("Luuy;")?.let { clazz ->
            clazz.methods.firstOrNull { it.name == "<init>" && it.parameterTypes.size >= 10 }?.let { method ->
                val impl = method.implementation ?: return@let
                val configure = impl.instructions.indexOfFirst { instruction ->
                    (instruction as? ReferenceInstruction)?.reference?.toString()?.startsWith(
                        "Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;",
                    ) == true
                }
                val runtimeBase = impl.instructions.indexOfFirst { instruction ->
                    (instruction as? ReferenceInstruction)?.reference?.toString() == "Luuy;->q:I" &&
                        instruction.opcode == Opcode.IPUT
                }
                val runtimeRange = impl.instructions.indexOfFirst { instruction ->
                    (instruction as? ReferenceInstruction)?.reference?.toString() == "Luuy;->r:Landroid/util/Range;" &&
                        instruction.opcode == Opcode.IPUT_OBJECT
                }
                if (configure == -1 || runtimeBase < 2 || runtimeRange == -1) return@let

                val getRange = """
                    invoke-static {v7, v9, v10}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoEncodingBitrateRange(Landroid/util/Range;Landroid/media/MediaFormat;Landroid/media/MediaCodec;)Landroid/util/Range;
                    move-result-object v7
                """.trimIndent().toInstructions(method)
                for ((offset, instruction) in getRange.withIndex()) {
                    impl.addInstruction(runtimeRange + offset, instruction)
                }

                val readBitrate = """
                    const-string v0, "bitrate"
                    invoke-virtual {v9, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I
                    move-result v0
                """.trimIndent().toInstructions(method)
                impl.replaceInstruction(runtimeBase - 2, readBitrate[0])
                impl.replaceInstruction(runtimeBase - 1, readBitrate[1])
                impl.addInstruction(runtimeBase, readBitrate[2])

                val apply = "invoke-static {v9, v10}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyVideoEncodingPreferences(Landroid/media/MediaFormat;Landroid/media/MediaCodec;)V"
                impl.addInstruction(configure, apply.toInstructions(method).first())
            }
        }
    }
}

private fun hookTomteMetadataCalls(method: MutableMethod, vectorFactorySubstring: String) {
    val impl = method.implementation ?: return
    val calls = impl.instructions.mapIndexedNotNull { index, instruction ->
        val reference = (instruction as? ReferenceInstruction)?.reference?.toString().orEmpty()
        if (reference.contains(vectorFactorySubstring)) index to instruction else null
    }
    check(calls.size == 3) { "Missing still capture tone, color or detail vector" }
    // v2 is the shot request, and v12/v13 are scratch registers at the vector calls.
    for ((kind, call) in calls.withIndex().reversed()) {
        val (index, instruction) = call
        val register = when (instruction) {
            is FiveRegisterInstruction -> instruction.registerC
            is Instruction3rc -> instruction.startRegister
            else -> error("Unexpected still capture vector invocation")
        }
        check(register <= 15 && register !in 12..13)
        method.addInstructionsWithLabels(index, """
            iget-object v13, v2, Lmwd;->G:Luec;
            const/4 v12, ${kind}
            invoke-static {v${register}, v13, v12}, ${looksHelper}->applyCaptureLookVector([FLuec;I)[F
            move-result-object v${register}
        """.trimIndent())
    }
    val typeIndex = impl.instructions.indexOfFirst {
        (it as? ReferenceInstruction)?.reference?.toString() == "Lcom/google/googlex/gcam/TomteMetadata;->e(I)V"
    }
    check(typeIndex >= 0) { "Missing still capture Look type" }
    val register = when (val instruction = impl.instructions[typeIndex]) {
        is FiveRegisterInstruction -> instruction.registerD
        is Instruction3rc -> instruction.startRegister + 1
        else -> error("Unexpected still capture Look type invocation")
    }
    check(register <= 15 && register != 13)
    method.addInstructionsWithLabels(typeIndex, """
        iget-object v13, v2, Lmwd;->G:Luec;
        invoke-static {v${register}, v13}, ${looksHelper}->captureNativeLookType(ILuec;)I
        move-result v${register}
    """.trimIndent())
}

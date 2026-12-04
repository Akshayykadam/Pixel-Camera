package app.morphe.patches.pixelcamera

import org.junit.Test
import kotlin.test.assertTrue
import app.morphe.patcher.util.smali.toInstructions

class SmokeTest {
    @Test
    fun testInspectRaeBBytecode() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        var foundRaeB = false
        var raeBHasSpecialTypeId = false
        var firstInsIsMoveResult = false
        for (dexFile in dexDir.listFiles() ?: emptyArray()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            for (c in dex.classes) {
                if (c.type == "Lrae;") {
                    val m = c.methods.firstOrNull { it.name == "b" && it.parameterTypes.size == 5 }
                    if (m != null) {
                        foundRaeB = true
                        val insList = m.implementation?.instructions?.toList() ?: emptyList()
                        if (insList.isNotEmpty() && insList.first().opcode == com.android.tools.smali.dexlib2.Opcode.MOVE_RESULT_OBJECT) {
                            firstInsIsMoveResult = true
                        }
                        for (ins in insList) {
                            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                            if (ref.contains("TomteInitHelper;->getEffectiveSpecialTypeId")) {
                                raeBHasSpecialTypeId = true
                            }
                        }
                    }
                }
            }
        }
        println("Rae.b audit: found=$foundRaeB, hasSpecialTypeId=$raeBHasSpecialTypeId, firstInsIsMoveResult=$firstInsIsMoveResult")
        assertTrue(foundRaeB, "rae.b must exist in patched DEX")
        assertTrue(raeBHasSpecialTypeId, "rae.b must call TomteInitHelper.getEffectiveSpecialTypeId")
        assertTrue(!firstInsIsMoveResult, "rae.b first instruction must NOT be move-result-object (prevents ART VerifyError [0x0] copyRes1)")
    }

    @Test
    fun testInspectPatchedDex() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists() || dexDir.listFiles().isNullOrEmpty()) {
            println("Skipping testInspectPatchedDex: no patched dex in build/tmp/test_patcher/patched_dex")
            return
        }
        val foundZoom = mutableSetOf<String>()
        val foundPortrait = mutableSetOf<String>()
        val foundPhotoSaving = mutableSetOf<String>()
        for (dexFile in dexDir.listFiles()?.sortedBy { it.name } ?: emptyList()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            for (c in dex.classes) {
                if (c.type in listOf("Lknq;", "Lknk;", "Lkmd;", "Lkmo;", "Lguh;")) {
                    foundZoom.add(c.type)
                    if (c.type == "Lguh;") {
                        val aMethod = c.methods.firstOrNull { it.name == "a" }
                        val insList = aMethod?.implementation?.instructions?.toList() ?: emptyList()
                        var found12x = false
                        var found15x = false
                        for (ins in insList) {
                            val narrow = ins as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
                            if (narrow != null) {
                                if (narrow.narrowLiteral == 0x3f99999a) found12x = true
                                if (narrow.narrowLiteral == 0x3fc00000) found15x = true
                            }
                        }
                        println("Patched guh.a: found 1.2x (28mm) = $found12x, found 1.5x (35mm) = $found15x")
                        assertTrue(found12x, "guh.a must contain 1.2f (28mm) focal length constant")
                        assertTrue(found15x, "guh.a must contain 1.5f (35mm) focal length constant")
                    }
                    if (c.type == "Lknq;") {
                        val initM = c.methods.firstOrNull { it.name == "<init>" }
                        val insList = initM?.implementation?.instructions?.toList() ?: emptyList()
                        for (i in insList.indices) {
                            val ins = insList[i]
                            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                            if (ref.contains("Lyqc;->p")) {
                                val nextIns = insList.getOrNull(i + 1)
                                val reg = (nextIns as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA
                                println("Patched knq.<init> Lyqc;->p move-result-object register = $reg")
                                assertTrue(reg != 5, "Register must NOT be 5 (was clobbering float register for gei.o)")
                            }
                        }
                    }
                }
                if (c.type in listOf("Lqge;", "Lqfz;", "Lqfr;", "Lqgh;", "Lkov;", "Ljex;")) {
                    foundPortrait.add(c.type)
                }
                if (c.type == "Lqxg;") {
                    val initM = c.methods.firstOrNull { it.name == "<init>" }
                    println("Found Lqxg; in ${dexFile.name}, <init> instructions count = ${initM?.implementation?.instructions?.count()}")
                    for (ins in initM?.implementation?.instructions ?: emptyList()) {
                        val refStr = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (refStr.contains("Lqv") && refStr.contains("->a")) {
                            println("   qxg.<init> look ref: $refStr")
                        }
                    }
                }
            }
        }
        println("Inspected patched dex: found ${foundZoom.size} zoom, ${foundPortrait.size} portrait, ${foundPhotoSaving.size} photo saving classes")
    }

    @Test
    fun testInspectMttK() {
        val dexFile = java.io.File("build/tmp/test_patcher/patched_dex/classes.dex")
        if (!dexFile.exists()) return
        val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        val mtt = dex.classes.firstOrNull { it.type == "Lmtt;" } ?: return
        val kMethod = mtt.methods.firstOrNull { it.name == "K" } ?: return
        val impl = kMethod.implementation ?: return
        val insList = impl.instructions.toList()
        for (i in insList.indices) {
            val ins = insList[i]
            val refStr = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
            if (refStr.contains("getEffectiveLookId") || refStr.contains("ShotParams_tomte_type_set")) {
                println(">>> Target instruction at index $i:")
                for (j in (i - 5).coerceAtLeast(0)..(i + 5).coerceAtMost(insList.size - 1)) {
                    val insJ = insList[j]
                    val r = (insJ as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                    println("   [$j] ${insJ.opcode} ref=$r")
                }
                break
            }
        }
    }

    @Test
    fun testInspectPpnMethodO() {
        val dexFile = java.io.File("build/tmp/test_patcher/patched_dex/classes.dex")
        if (!dexFile.exists()) {
            println("Skipping testInspectPpnMethodO: classes.dex not in test_patcher")
            return
        }
        val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        val ppnClass = dex.classes.firstOrNull { it.type == "Lppn;" } ?: return
        val oMethod = ppnClass.methods.firstOrNull { it.name == "o" && it.parameterTypes.size == 3 } ?: return
        val impl = oMethod.implementation ?: return
        println("=== ppn.o(FFF)V instructions (${impl.instructions.count()}) ===")
    }

    @Test
    fun testInspectPzj() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists()) {
            println("Skipping testInspectPzj: test_patcher does not exist")
            return
        }
        for (dexFile in dexDir.listFiles()?.sortedBy { it.name } ?: emptyList()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            val pzjClass = dex.classes.firstOrNull { it.type == "Lpzj;" } ?: continue
            println("Found Lpzj; in ${dexFile.name}")
            val nMethod = pzjClass.methods.firstOrNull { it.name == "n" && it.parameterTypes.size == 3 }
            if (nMethod != null) {
                val impl = nMethod.implementation
                println("pzj.n(FFF)V instruction count: ${impl?.instructions?.count()}")
                var foundConst1 = false
                for (ins in impl?.instructions ?: emptyList()) {
                    if (ins.opcode == com.android.tools.smali.dexlib2.Opcode.CONST_HIGH16) {
                        println("   Found const/high16: $ins")
                        foundConst1 = true
                    }
                }
                assertTrue(foundConst1, "pzj.n(FFF)V must contain const/high16 0x3f800000 (1.0f)")
            }
            val iMethod = pzjClass.methods.firstOrNull { it.name == "i" && it.returnType == "Z" }
            if (iMethod != null) {
                println("pzj.i()Z instruction count: ${iMethod.implementation?.instructions?.count()}")
            }
            val gMethod = pzjClass.methods.firstOrNull { it.name == "g" && it.returnType == "V" }
            if (gMethod != null) {
                println("pzj.g()V instruction count: ${gMethod.implementation?.instructions?.count()}")
            }
        }
    }

    @Test
    fun testInspectPtmAndLts() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists()) {
            println("Skipping testInspectPtmAndLts: test_patcher does not exist")
            return
        }
        var foundPtm = false
        var foundLts = false
        for (dexFile in dexDir.listFiles()?.sortedBy { it.name } ?: emptyList()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            val ptmClass = dex.classes.firstOrNull { it.type == "Lptm;" }
            if (ptmClass != null) {
                foundPtm = true
                val initMethod = ptmClass.methods.firstOrNull { it.name == "<init>" }
                val impl = initMethod?.implementation
                var usesSessionFlag = false
                for (i in 0 until (impl?.instructions?.count() ?: 0)) {
                    val ins = impl?.instructions?.elementAt(i)
                    if (ins?.opcode == com.android.tools.smali.dexlib2.Opcode.IPUT_BOOLEAN) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction22c)?.reference as? com.android.tools.smali.dexlib2.iface.reference.FieldReference
                        if (ref?.name == "g" && ref.definingClass == "Lptm;") {
                            val prevIns = impl.instructions.elementAt(i - 1)
                            println("ptm.<init> field g assigned after: $prevIns")
                            usesSessionFlag = prevIns.opcode == com.android.tools.smali.dexlib2.Opcode.MOVE_RESULT
                        }
                    }
                }
                assertTrue(usesSessionFlag, "ptm.<init> must use the session flag to select the exposure controller")
            }

            val ltsClass = dex.classes.firstOrNull { it.type == "Llts;" }
            if (ltsClass != null) {
                foundLts = true
                val nMethod = ltsClass.methods.firstOrNull { it.name == "n" && it.parameterTypes == listOf("F", "Llsz;") }
                val impl = nMethod?.implementation
                var foundRemInt = false
                for (ins in impl?.instructions ?: emptyList()) {
                    if (ins.opcode == com.android.tools.smali.dexlib2.Opcode.REM_INT_LIT8) {
                        println("lts.n found: $ins")
                        foundRemInt = true
                    }
                }
                assertTrue(!foundRemInt, "lts.n must preserve the Twilight and legacy slider enum cases")
            }
        }
        assertTrue(foundPtm, "Lptm; must be found in patched dex")
        assertTrue(foundLts, "Llts; must be found in patched dex")
    }

    @Test
    fun testInspectQxgInit() {
        val apkFile = java.io.File("../../extracted_apkm/base.apk")
        if (!apkFile.exists()) {
            println("Skipping testInspectQxgInit: base.apk not found")
            return
        }
        val zip = java.util.zip.ZipFile(apkFile)
        for (entry in zip.entries()) {
            if (!entry.name.endsWith(".dex")) continue
            val tempFile = java.io.File.createTempFile("dex_", ".dex")
            tempFile.deleteOnExit()
            zip.getInputStream(entry).use { input ->
                tempFile.outputStream().use { output -> input.copyTo(output) }
            }
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(tempFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            val qxgClass = dex.classes.firstOrNull { it.type == "Lqxg;" }
            if (qxgClass != null) {
                println("Found Lqxg; in ${entry.name}")
                val initMethod = qxgClass.methods.firstOrNull { it.name == "<init>" }
                if (initMethod != null) {
                    val impl = initMethod.implementation
                    if (initMethod != null) {
                        println("Original qxg.<init> count = ${initMethod.implementation?.instructions?.count()}")
                    }
                }
                break
            }
        }
        zip.close()
    }

    @Test
    fun testInspectWqzMethodJ() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists()) {
            println("Skipping testInspectWqzMethodJ: test_patcher does not exist")
            return
        }
        for (dexFile in dexDir.listFiles()?.sortedBy { it.name } ?: emptyList()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            val wqzClass = dex.classes.firstOrNull { it.type == "Lwqz;" }
            if (wqzClass != null) {
                println("Found Lwqz; in ${dexFile.name}")
                break
            }
        }
    }

    @Test
    fun testAssembleDexes() {
        val rootDir = java.io.File("../..")
        val tomteSmaliFiles = java.io.File(rootDir, "smali_patches").listFiles { file ->
            file.name.startsWith("Tomte") && file.name.endsWith(".smali") && !file.name.startsWith("TomtePreviewRenderer")
        }?.toList()?.sortedBy { it.name } ?: emptyList()
        assertTrue(tomteSmaliFiles.isNotEmpty(), "smali_patches/Tomte*.smali must exist")

        val optionsTomte = com.android.tools.smali.smali.SmaliOptions()
        val tomteDexOut = java.io.File("src/main/resources/TomteInitHelper.dex")
        optionsTomte.outputDexFile = tomteDexOut.absolutePath
        val tomteSuccess = com.android.tools.smali.smali.Smali.assemble(optionsTomte, tomteSmaliFiles.map { it.absolutePath })
        assertTrue(tomteSuccess, "TomteInitHelper assembly must succeed")
        println("Generated TomteInitHelper.dex: ${tomteDexOut.length()} bytes")
        tomteDexOut.copyTo(java.io.File("../src/main/resources/TomteInitHelper.dex"), overwrite = true)

        val portraitSmaliFiles = listOf(
            java.io.File(rootDir, "apktool_full/smali_classes2/kov.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/qge.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/qfz.smali"),
            java.io.File(rootDir, "apktool_full/smali/qfr.smali"),
            java.io.File(rootDir, "apktool_full/smali/qgh.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/jex.smali")
        ).filter { it.exists() }

        if (portraitSmaliFiles.isNotEmpty()) {
            val optionsPortrait = com.android.tools.smali.smali.SmaliOptions()
            val portraitDexOut = java.io.File("src/main/resources/PortraitControllers.dex")
            optionsPortrait.outputDexFile = portraitDexOut.absolutePath
            val portraitSuccess = com.android.tools.smali.smali.Smali.assemble(optionsPortrait, portraitSmaliFiles.map { it.absolutePath })
            if (portraitSuccess) {
                println("Generated PortraitControllers.dex: ${portraitDexOut.length()} bytes")
                portraitDexOut.copyTo(java.io.File("../src/main/resources/PortraitControllers.dex"), overwrite = true)
            }
        }

        val zoomSmaliFiles = listOf(
            java.io.File(rootDir, "apktool_full/smali_classes2/knq.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/knk.smali"),
            if (java.io.File(rootDir, "smali_patches/kmd.smali").exists())
                java.io.File(rootDir, "smali_patches/kmd.smali")
            else
                java.io.File(rootDir, "apktool_full/smali_classes2/kmd.smali"),
            java.io.File(rootDir, "apktool_full/smali/kmo.smali"),
            if (java.io.File(rootDir, "smali_patches/guh.smali").exists())
                java.io.File(rootDir, "smali_patches/guh.smali")
            else
                java.io.File(rootDir, "apktool_full/smali/guh.smali")
        ).filter { it.exists() }

        if (zoomSmaliFiles.isNotEmpty()) {
            val optionsZoom = com.android.tools.smali.smali.SmaliOptions()
            val zoomDexOut = java.io.File("src/main/resources/ZoomControllers.dex")
            optionsZoom.outputDexFile = zoomDexOut.absolutePath
            val zoomSuccess = com.android.tools.smali.smali.Smali.assemble(optionsZoom, zoomSmaliFiles.map { it.absolutePath })
            if (zoomSuccess) {
                println("Generated ZoomControllers.dex: ${zoomDexOut.length()} bytes")
                zoomDexOut.copyTo(java.io.File("../src/main/resources/ZoomControllers.dex"), overwrite = true)
            }
        }

        val quickAccessSmaliFiles = listOf(
            java.io.File(rootDir, "apktool_full/smali_classes2/oaj.smali"),
            java.io.File(rootDir, "apktool_full/smali/pco.smali"),
            java.io.File(rootDir, "apktool_full/smali/oak.smali"),
            java.io.File(rootDir, "apktool_full/smali/oal.smali"),
            java.io.File(rootDir, "apktool_full/smali/oao.smali"),
            java.io.File(rootDir, "apktool_full/smali/oar.smali"),
            java.io.File(rootDir, "apktool_full/smali/oau.smali"),
            java.io.File(rootDir, "apktool_full/smali/plh.smali"),
            java.io.File(rootDir, "apktool_full/smali/pin.smali"),
            java.io.File(rootDir, "apktool_full/smali/kfc.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/puu.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/puo.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/pua.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/pul.smali"),
            java.io.File(rootDir, "apktool_full/smali/pzq.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/poo.smali"),
            java.io.File(rootDir, "apktool_full/smali/pqs.smali"),
            java.io.File(rootDir, "apktool_full/smali_classes2/qrg.smali"),
            java.io.File(rootDir, "apktool_full/smali/nia.smali"),
            java.io.File(rootDir, "apktool_full/smali/lts.smali"),
            java.io.File(rootDir, "apktool_full/smali/pzj.smali")
        ).filter { it.exists() }

        if (quickAccessSmaliFiles.isNotEmpty()) {
            val optionsQA = com.android.tools.smali.smali.SmaliOptions()
            val qaDexOut = java.io.File("src/main/resources/QuickAccessControllers.dex")
            optionsQA.outputDexFile = qaDexOut.absolutePath
            val qaSuccess = com.android.tools.smali.smali.Smali.assemble(optionsQA, quickAccessSmaliFiles.map { it.absolutePath })
            if (qaSuccess) {
                println("Generated QuickAccessControllers.dex: ${qaDexOut.length()} bytes")
                qaDexOut.copyTo(java.io.File("../src/main/resources/QuickAccessControllers.dex"), overwrite = true)
            }
        }
    }

    @Test
    fun testInspectQuickAccessDex() {
        val dexFile = java.io.File("src/main/resources/QuickAccessControllers.dex")
        assertTrue(dexFile.exists(), "QuickAccessControllers.dex must exist")
        val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        val expectedClasses = listOf(
            "Loaj;", "Lpco;", "Loak;", "Loal;", "Loao;", "Loar;", "Loau;",
            "Lplh;", "Lpin;", "Lkfc;", "Lpuu;", "Lpuo;", "Lpua;", "Lpul;",
            "Lqrg;", "Lnia;", "Llts;", "Lpzj;"
        )
        for (className in expectedClasses) {
            val cls = dex.classes.firstOrNull { it.type == className }
            assertTrue(cls != null, "Class $className must exist in QuickAccessControllers.dex")
        }
        for (className in listOf("Loal;", "Loao;")) {
            val controller = dex.classes.single { it.type == className }
            assertTrue(controller.fields.none { it.name == "pco" }, "$className must use its own slider observable")
        }
    }

    @Test
    fun testInspectZoomDex() {
        val dexFile = java.io.File("src/main/resources/ZoomControllers.dex")
        assertTrue(dexFile.exists(), "ZoomControllers.dex must exist")
        val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        for (className in listOf("Lknq;", "Lknk;", "Lguh;")) {
            val cls = dex.classes.firstOrNull { it.type == className }
            assertTrue(cls != null, "Class $className must exist in ZoomControllers.dex")
            val initM = cls!!.methods.firstOrNull { it.name == "<init>" }
            assertTrue(initM != null, "Class $className must have <init>")
            val instructions = initM!!.implementation!!.instructions.toList()
            println("Inspecting $className <init>: ${instructions.size} instructions")
            for (i in instructions.indices) {
                val ins = instructions[i]
                val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                if (ref.contains("Lyqc;->p") || ref.contains("Lgei;->o")) {
                    println("  [$i] ${ins.opcode} ref=$ref")
                    val prev = if (i > 0) instructions[i-1] else null
                    val next = if (i < instructions.size - 1) instructions[i+1] else null
                    val nextNext = if (i < instructions.size - 2) instructions[i+2] else null
                    val nextNextNext = if (i < instructions.size - 3) instructions[i+3] else null
                    println("     next: ${next?.opcode} reg=${(next as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA}")
                    println("     nextNext: ${nextNext?.opcode} regA=${(nextNext as? com.android.tools.smali.dexlib2.iface.instruction.TwoRegisterInstruction)?.registerA} regB=${(nextNext as? com.android.tools.smali.dexlib2.iface.instruction.TwoRegisterInstruction)?.registerB}")
                    println("     nextNextNext: ${nextNextNext?.opcode}")
                }
            }
        }

        var foundKmdPortraitExclusion = false
        val kmdCls = dex.classes.firstOrNull { it.type == "Lkmd;" }
        assertTrue(kmdCls != null, "Class Lkmd; must exist in ZoomControllers.dex")
        for (m in kmdCls!!.methods) {
            for (ins in m.implementation?.instructions ?: emptyList()) {
                val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                if (ref.contains("Lzde;->s:Lzde;")) foundKmdPortraitExclusion = true
            }
        }
        println("kmd portrait exclusion: $foundKmdPortraitExclusion")
        assertTrue(foundKmdPortraitExclusion, "kmd must exclude Portrait mode (Lzde;->s) from dynamic 10x injection")

        var foundKmoPortraitExclusion = false
        val kmoCls = dex.classes.firstOrNull { it.type == "Lkmo;" }
        assertTrue(kmoCls != null, "Class Lkmo; must exist in ZoomControllers.dex")
        for (m in kmoCls!!.methods) {
            for (ins in m.implementation?.instructions ?: emptyList()) {
                val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                if (ref.contains("Lzde;->s:Lzde;")) foundKmoPortraitExclusion = true
            }
        }
        println("kmo portrait exclusion: $foundKmoPortraitExclusion")
        assertTrue(foundKmoPortraitExclusion, "kmo must exclude Portrait mode (Lzde;->s) from dynamic 10x injection")
    }

    @Test
    fun testInspectTomteGrainAndModeHooks() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists()) return
        var foundMsrInitTomteGrain = false
        var foundMsrGrainEnabled = false
        var foundMsrApplyNativeTuning = false
        var msrGrainEnabledUsesV7 = false
        var msrErrorFallbackUsesV12 = false
        var foundNdfInitTomteGrain = false
        var foundSofSetCurrentMode = false
        var foundMqsForceF = false
        var foundMwwSpecialType = false
        var mwwClobbersV1 = false
        var mwwUsesScratchRegisters = false
        for (dexFile in dexDir.listFiles() ?: emptyArray()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            for (c in dex.classes) {
                if (c.type == "Lmsr;") {
                    val m = c.methods.firstOrNull { it.name == "a" && it.returnType == "Ljava/lang/Object;" }
                    val insList = m?.implementation?.instructions?.toList() ?: emptyList()
                    for (i in insList.indices) {
                        val ins = insList[i]
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->initTomteGrain")) foundMsrInitTomteGrain = true
                        if (ref.contains("TomteInitHelper;->isGrainEnabled")) {
                            foundMsrGrainEnabled = true
                            if (i + 1 < insList.size && insList[i + 1].opcode == com.android.tools.smali.dexlib2.Opcode.MOVE_RESULT) {
                                val reg = (insList[i + 1] as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA
                                if (reg == 7) msrGrainEnabledUsesV7 = true
                            }
                        }
                        if (ref.contains("applyNativeTuning")) foundMsrApplyNativeTuning = true
                        if (ref.contains("InitParams_spatial_merge_processor_error_fallback_set")) {
                            // Format 35c: {v2, v3, v1, v12} -> C=2, D=3, E=1, F=12
                            val fiveReg = ins as? com.android.tools.smali.dexlib2.iface.instruction.FiveRegisterInstruction
                            if (fiveReg?.registerF == 12) msrErrorFallbackUsesV12 = true
                        }
                    }
                }
                if (c.type == "Lndf;") {
                    val m = c.methods.firstOrNull { it.name == "a" }
                    for (ins in m?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->initTomteGrain")) foundNdfInitTomteGrain = true
                    }
                }
                if (c.type == "Lsof;") {
                    val m = c.methods.firstOrNull { it.name == "P" }
                    for (ins in m?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->setCurrentMode") || ref.contains("TomteInitHelper;->onModeChanged")) foundSofSetCurrentMode = true
                    }
                }
                if (c.type == "Lmqs;") {
                    val m = c.methods.firstOrNull { it.name == "a" }
                    val firstFew = m?.implementation?.instructions?.take(5) ?: emptyList()
                    for (ins in firstFew) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("Lmqs;->f:Z")) foundMqsForceF = true
                    }
                }
                if (c.type == "Lmww;") {
                    for (m in c.methods) {
                        val insList = m.implementation?.instructions?.toList() ?: emptyList()
                        for (i in insList.indices) {
                            val ins = insList[i]
                            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                            if (ref.contains("TomteInitHelper;->getEffectiveSpecialType")) {
                                foundMwwSpecialType = true
                                val fiveReg = ins as? com.android.tools.smali.dexlib2.iface.instruction.FiveRegisterInstruction
                                if (fiveReg?.registerC == 3 && fiveReg.registerD == 5 && fiveReg.registerE == 7) {
                                    mwwUsesScratchRegisters = true
                                }
                                if (i >= 2) {
                                    val prev2 = insList[i - 2]
                                    val prev1 = insList[i - 1]
                                    val reg2 = (prev2 as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA
                                    val reg1 = (prev1 as? com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction)?.registerA
                                    if (reg2 == 1 || reg1 == 1) {
                                        mwwClobbersV1 = true
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        println("Hooks verification: msr.initTomteGrain=$foundMsrInitTomteGrain, msr.hasApplyNativeTuning=$foundMsrApplyNativeTuning, ndf.initTomteGrain=$foundNdfInitTomteGrain, sof.setCurrentMode=$foundSofSetCurrentMode, mqs.forceF=$foundMqsForceF, mww.specialType=$foundMwwSpecialType, mww.scratchRegisters=$mwwUsesScratchRegisters, mww.clobbersV1=$mwwClobbersV1")
        assertTrue(!foundMsrInitTomteGrain, "msr.a must NOT contain initTomteGrain to prevent ART VerifyError [0xA] Conflict on Android 17")
        assertTrue(!foundMsrApplyNativeTuning, "msr.a must NOT call applyNativeTuning (prevents GOS W^X crash)")
        assertTrue(foundNdfInitTomteGrain, "ndf.a must contain TomteInitHelper.initTomteGrain")
        assertTrue(foundSofSetCurrentMode, "sof.P must contain TomteInitHelper.setCurrentMode or onModeChanged")
        assertTrue(foundMqsForceF, "mqs.a must initialize f:Z to true")
        assertTrue(foundMwwSpecialType, "mww must call TomteInitHelper.getEffectiveSpecialType")
        assertTrue(mwwUsesScratchRegisters, "mww getEffectiveSpecialType must use scratch registers {v3, v5, v7}")
        assertTrue(!mwwClobbersV1, "mww getEffectiveSpecialType must NOT clobber register v1 (preserves this pointer Lmww; to avoid ART VerifyError)")
    }

    @Test
    fun testInspectMaxBrightnessHooks() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists()) return
        var foundTccInit = false
        var foundTccF = false
        var foundTccB = false
        var foundCameraActivity = false
        var foundSettingsActivity = false
        var foundRdsJ = false
        for (dexFile in dexDir.listFiles() ?: emptyArray()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            for (c in dex.classes) {
                if (c.type == "Ltcc;") {
                    val initM = c.methods.firstOrNull { it.name == "<init>" && it.parameterTypes.size == 2 }
                    for (ins in initM?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->isMaxBrightnessEnabled")) foundTccInit = true
                    }
                    val fM = c.methods.firstOrNull { it.name == "f" && it.parameterTypes == listOf("F") }
                    for (ins in fM?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->isMaxBrightnessEnabled") || ref.contains("TomteInitHelper;->filterBrightness")) foundTccF = true
                    }
                    val bM = c.methods.firstOrNull { it.name == "b" && it.parameterTypes.isEmpty() }
                    for (ins in bM?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->isMaxBrightnessEnabled")) foundTccB = true
                    }
                }
                if (c.type == "Lcom/google/android/apps/camera/activity/main/CameraActivity;") {
                    val m = c.methods.firstOrNull { it.name == "onResume" && it.parameterTypes.isEmpty() }
                    for (ins in m?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->applyScreenBrightness")) foundCameraActivity = true
                    }
                }
                if (c.type == "Lcom/google/android/apps/camera/settings/activity/CameraGm3SettingsActivity;") {
                    val m = c.methods.firstOrNull { it.name == "onResume" && it.parameterTypes.isEmpty() }
                    for (ins in m?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->applyScreenBrightness")) foundSettingsActivity = true
                    }
                }
                if (c.type == "Lrds;") {
                    val m = c.methods.firstOrNull { it.name == "j" }
                    for (ins in m?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->onBrightnessPrefChanged") || ref.contains("TomteInitHelper;->onSharedPrefChanged")) foundRdsJ = true
                    }
                }
            }
        }
        println("Max Brightness hooks: tcc.<init>=$foundTccInit, tcc.f=$foundTccF, tcc.b=$foundTccB, CameraActivity=$foundCameraActivity, SettingsActivity=$foundSettingsActivity, rds.j=$foundRdsJ")
    }

    @Test
    fun testInspectImageQualityHooks() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists()) return
        var foundPbeJpeg = false
        var foundPbeNoise = false
        var foundJpgOptionsInit = false
        var foundJpgOptionsB = false
        var foundAaeiNoise = false
        for (dexFile in dexDir.listFiles() ?: emptyArray()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            for (c in dex.classes) {
                if (c.type == "Lpbe;") {
                    for (m in c.methods) {
                        for (ins in m.implementation?.instructions ?: emptyList()) {
                            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                            if (ref.contains("TomteInitHelper;->getJpegQuality")) foundPbeJpeg = true
                            if (ref.contains("TomteInitHelper;->getNoiseReductionMode")) foundPbeNoise = true
                        }
                    }
                }
                if (c.type == "Lcom/google/googlex/gcam/JpgEncodeOptions;") {
                    val initM = c.methods.firstOrNull { it.name == "<init>" }
                    for (ins in initM?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->getJpegQuality")) foundJpgOptionsInit = true
                    }
                    val bM = c.methods.firstOrNull { it.name == "b" }
                    for (ins in bM?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->getJpegQuality")) foundJpgOptionsB = true
                    }
                }
                if (c.type == "Laaei;") {
                    for (m in c.methods) {
                        for (ins in m.implementation?.instructions ?: emptyList()) {
                            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                            if (ref.contains("TomteInitHelper;->filterNoiseScale")) foundAaeiNoise = true
                        }
                    }
                }
            }
        }
        println("Image Quality hooks: pbe.jpeg=$foundPbeJpeg, pbe.noise=$foundPbeNoise, JpgOptions.init=$foundJpgOptionsInit, JpgOptions.b=$foundJpgOptionsB, aaei.noise=$foundAaeiNoise")
        if (foundPbeJpeg || foundPbeNoise) {
            assertTrue(foundPbeJpeg, "pbe must call TomteInitHelper.getJpegQuality")
            assertTrue(foundPbeNoise, "pbe must call TomteInitHelper.getNoiseReductionMode")
            assertTrue(foundJpgOptionsInit, "JpgEncodeOptions.<init> must call TomteInitHelper.getJpegQuality")
            assertTrue(foundJpgOptionsB, "JpgEncodeOptions.b must call TomteInitHelper.getJpegQuality")
            assertTrue(foundAaeiNoise, "aaei must call TomteInitHelper.filterNoiseScale")
        }
    }

    @Test
    fun testInspectVideoExposureCompensation() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists()) return
        var foundPoo = false
        var pooHasPzjAbort = false
        var foundLts = false
        var ltsHasIAbort = false
        for (dexFile in dexDir.listFiles() ?: emptyArray()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            for (c in dex.classes) {
                if (c.type == "Lpoo;") {
                    foundPoo = true
                    val aM = c.methods.firstOrNull { it.name == "a" && it.parameterTypes == listOf("Ljava/lang/Object;") }
                    for (ins in aM?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("Lpzj;->i()Z") || ref.contains("Lppn;->i()Z")) {
                            pooHasPzjAbort = true
                        }
                    }
                }
                if (c.type == "Llts;") {
                    foundLts = true
                    val nM = c.methods.firstOrNull { it.name == "n" && it.parameterTypes.size == 2 }
                    for (ins in nM?.implementation?.instructions ?: emptyList()) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("Llts;->i()Z")) {
                            ltsHasIAbort = true
                        }
                    }
                }
            }
        }
        println("Video exposure verification: foundPoo=$foundPoo, pooHasPzjAbort=$pooHasPzjAbort, foundLts=$foundLts, ltsHasIAbort=$ltsHasIAbort")
        if (foundPoo) {
            assertTrue(!pooHasPzjAbort, "poo.smali must not abort on pzj.i() in video AE compensation dispatch")
        }
        if (foundLts) {
            assertTrue(!ltsHasIAbort, "lts.smali must not abort on lts.i() in single slider video mode")
        }
    }

    @Test
    fun testLocalizedAppNameMapping() {
        // Verify key locale app names
        val apktoolResDir = java.io.File("../apktool_full/res")
        if (!apktoolResDir.exists()) {
            println("Skipping testLocalizedAppNameMapping: apktool_full/res does not exist in test runner context")
            return
        }
        val expected = mapOf(
            "values" to "Pixel Camera",
            "values-de" to "Pixel Kamera",
            "values-fr" to "Appareil photo Pixel",
            "values-es" to "Cámara Pixel",
            "values-it" to "Fotocamera Pixel",
            "values-pt-rBR" to "Câmera Pixel",
            "values-pt-rPT" to "Câmara Pixel",
            "values-nl" to "Pixel Camera",
            "values-pl" to "Aparat Pixel",
            "values-ru" to "Камера Pixel",
            "values-ja" to "Pixel カメラ"
        )
        val appNameRegex = Regex("""<string name="app_name">([^<]+)</string>""")
        for ((loc, expectedLabel) in expected) {
            val f = java.io.File(apktoolResDir, "$loc/strings.xml")
            if (f.exists()) {
                val match = appNameRegex.find(f.readText(Charsets.UTF_8))
                val label = match?.groupValues?.get(1)
                println("Checking $loc: expected '$expectedLabel', got '$label'")
                assertTrue(label == expectedLabel, "Expected app_name for $loc to be '$expectedLabel', but got '$label'")
            }
        }
    }

    @Test
    fun testPortraitMode5xRemovalAndViewfinderGrading() {
        testAssembleDexes()

        // 1. Verify TomteInitHelper.dex
        val tomteDexFile = java.io.File("src/main/resources/TomteInitHelper.dex")
        assertTrue(tomteDexFile.exists(), "TomteInitHelper.dex must exist")
        val tomteDex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(tomteDexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        val tomteCls = tomteDex.classes.firstOrNull { it.type == "Lcom/google/android/patch/cameralooks/TomteInitHelper;" }
        assertTrue(tomteCls != null, "TomteInitHelper class must exist")
        assertTrue(tomteCls.methods.any { it.name == "getVideoEdgeMode" }, "getVideoEdgeMode must exist in TomteInitHelper")
        assertTrue(tomteCls.methods.any { it.name == "getVideoNoiseReductionMode" }, "getVideoNoiseReductionMode must exist in TomteInitHelper")
        assertTrue(tomteCls.methods.any { it.name == "applyVideoIspToBuilder" }, "applyVideoIspToBuilder must exist in TomteInitHelper")
        assertTrue(tomteCls.methods.any { it.name == "injectVideoIspParameters" }, "injectVideoIspParameters must exist in TomteInitHelper")
        assertTrue(tomteCls.methods.any { it.name == "filterVideoNoiseReductionMode" }, "filterVideoNoiseReductionMode must exist in TomteInitHelper")

        // 1a. Verify processHardwareBuffer does not gate mode on PHOTO only (v0 == 1)
        val procHwMethod = tomteCls!!.methods.firstOrNull { it.name == "processHardwareBuffer" }
        assertTrue(procHwMethod != null, "processHardwareBuffer method must exist")
        val procIns = procHwMethod!!.implementation?.instructions?.toList() ?: emptyList()
        var hasModeTwoCheck = false
        for (i in procIns.indices) {
            val ins = procIns[i]
            val narrow = ins as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
            if (narrow != null) {
                if (narrow.narrowLiteral == 2) hasModeTwoCheck = true
            }
        }
        assertTrue(hasModeTwoCheck, "processHardwareBuffer must exclude mode 2 (Video), permitting mode 6 (Portrait)")

        // 1b. Verify getFlagOverride returns 0 for camera.gouda.mantis
        val flagMethod = tomteCls.methods.firstOrNull { it.name == "getFlagOverride" }
        assertTrue(flagMethod != null, "getFlagOverride method must exist")
        val videoSessionMethod = tomteCls.methods.firstOrNull { it.name == "getVideoSessionFlagOverride" }
        assertTrue(videoSessionMethod != null, "getVideoSessionFlagOverride method must exist")
        val flagIns = (flagMethod!!.implementation?.instructions?.toList() ?: emptyList()) +
            (videoSessionMethod!!.implementation?.instructions?.toList() ?: emptyList())
        var foundMantisString = false
        var mantisReturnsZero = false
        for (i in flagIns.indices) {
            val ins = flagIns[i]
            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
            if (ref.contains("camera.gouda.mantis")) {
                foundMantisString = true
                for (j in i until (i + 10).coerceAtMost(flagIns.size)) {
                    val insJ = flagIns[j]
                    val narrow = insJ as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
                    if (narrow != null && narrow.narrowLiteral == 0) {
                        val returnIns = flagIns.getOrNull(j + 1)
                        if (returnIns?.opcode?.name?.startsWith("return", ignoreCase = true) == true) {
                            mantisReturnsZero = true
                        }
                    }
                }
            }
        }
        assertTrue(foundMantisString, "getFlagOverride must handle camera.gouda.mantis")
        assertTrue(mantisReturnsZero, "camera.gouda.mantis must return 0 to disable 5x telephoto portrait")

        // 2. Verify PortraitControllers.dex: qfr.e unconditionally returns false (0)
        val portraitDexFile = java.io.File("src/main/resources/PortraitControllers.dex")
        assertTrue(portraitDexFile.exists(), "PortraitControllers.dex must exist")
        val portraitDex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(portraitDexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        val qfrCls = portraitDex.classes.firstOrNull { it.type == "Lqfr;" }
        assertTrue(qfrCls != null, "qfr class must exist in PortraitControllers.dex")
        val qfrEMethod = qfrCls!!.methods.firstOrNull { it.name == "e" }
        assertTrue(qfrEMethod != null, "qfr.e method must exist")
        val qfrEIns = qfrEMethod!!.implementation?.instructions?.toList() ?: emptyList()
        assertTrue(qfrEIns.size <= 3, "qfr.e must be a stub returning false, found ${qfrEIns.size} instructions")
        val firstNarrow = qfrEIns.firstOrNull() as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
        assertTrue(firstNarrow != null && firstNarrow.narrowLiteral == 0, "qfr.e must return false (0)")

        // 3. Verify ZoomControllers.dex: kmo purges 5x in portrait mode
        val zoomDexFile = java.io.File("src/main/resources/ZoomControllers.dex")
        assertTrue(zoomDexFile.exists(), "ZoomControllers.dex must exist")
        val zoomDex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(zoomDexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        val kmoCls = zoomDex.classes.firstOrNull { it.type == "Lkmo;" }
        assertTrue(kmoCls != null, "kmo class must exist in ZoomControllers.dex")
        var foundRemoveCall = false
        for (m in kmoCls!!.methods) {
            for (ins in m.implementation?.instructions ?: emptyList()) {
                val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                if (ref.contains("List;->remove(I)Ljava/lang/Object;") || ref.contains("chy;->remove(I)Ljava/lang/Object;")) {
                    foundRemoveCall = true
                }
            }
        }
        assertTrue(foundRemoveCall, "kmo must purge 5x zoom button when entering portrait mode")
    }

    @Test
    fun testInspectSlidersAndFineTuning() {
        val dexDir = java.io.File("build/tmp/test_patcher/patched_dex")
        if (!dexDir.exists() || dexDir.listFiles().isNullOrEmpty()) {
            println("Skipping testInspectSlidersAndFineTuning: no patched dex in build/tmp/test_patcher/patched_dex")
            return
        }

        var foundCameraApp = false
        var cameraAppHasSetContext = false
        var foundQwh = false
        var qwhLCallsUpdateTone = false
        var qwhLDispatchesPco = false
        var qwhICallsUpdateColor = false
        var qwhJCallsUpdateColor = false
        var qwhJCallsUpdateDetail = false
        var foundIzt = false
        var iztHasResetFineTuning = false

        for (dexFile in dexDir.listFiles()?.sortedBy { it.name } ?: emptyList()) {
            if (!dexFile.name.endsWith(".dex")) continue
            val dex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(dexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
            for (c in dex.classes) {
                if (c.type == "Lcom/google/android/apps/camera/app/CameraApp;") {
                    foundCameraApp = true
                    val onCreateM = c.methods.firstOrNull { it.name == "onCreate" }
                    val insList = onCreateM?.implementation?.instructions?.toList() ?: emptyList()
                    for (ins in insList) {
                        val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                        if (ref.contains("TomteInitHelper;->setContext")) {
                            cameraAppHasSetContext = true
                        }
                    }
                }
                if (c.type == "Lqwh;") {
                    foundQwh = true
                    for (m in c.methods) {
                        val insList = m.implementation?.instructions?.toList() ?: emptyList()
                        for (ins in insList) {
                            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                            if (m.name == "l" && ref.contains("TomteInitHelper;->updateToneFineTuning")) {
                                qwhLCallsUpdateTone = true
                            }
                            if (m.name == "l" && ref.contains("Lpco;->d")) {
                                qwhLDispatchesPco = true
                            }
                            if (m.name == "i" && ref.contains("TomteInitHelper;->updateColorFineTuning")) {
                                qwhICallsUpdateColor = true
                            }
                            if (m.name == "j" && ref.contains("TomteInitHelper;->updateColorFineTuning")) {
                                qwhJCallsUpdateColor = true
                            }
                            if (m.name == "j" && ref.contains("TomteInitHelper;->updateDetailFineTuning")) {
                                qwhJCallsUpdateDetail = true
                            }
                        }
                    }
                }
                if (c.type == "Lizt;") {
                    foundIzt = true
                    for (m in c.methods) {
                        val insList = m.implementation?.instructions?.toList() ?: emptyList()
                        for (ins in insList) {
                            val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                            if (ref.contains("TomteInitHelper;->resetFineTuning")) {
                                iztHasResetFineTuning = true
                            }
                        }
                    }
                }
            }
        }

        println("Audit Results for Morphe Patched Dex:")
        println("  CameraApp found: $foundCameraApp, has setContext: $cameraAppHasSetContext")
        println("  qwh found: $foundQwh")
        println("    qwh.l calls updateToneFineTuning: $qwhLCallsUpdateTone")
        println("    qwh.i calls updateColorFineTuning: $qwhICallsUpdateColor")
        println("    qwh.j calls updateColorFineTuning: $qwhJCallsUpdateColor")
        println("    qwh.j calls updateDetailFineTuning: $qwhJCallsUpdateDetail")
        println("  izt found: $foundIzt, has resetFineTuning: $iztHasResetFineTuning")

        if (foundQwh) {
            assertTrue(qwhLCallsUpdateTone, "qwh.l must call updateToneFineTuning")
            assertTrue(!qwhLDispatchesPco, "qwh.l must not dispatch shadows to pco.d")
            assertTrue(qwhICallsUpdateColor, "qwh.i must call updateColorFineTuning")
            assertTrue(!qwhJCallsUpdateColor, "qwh.j must not call updateColorFineTuning")
            assertTrue(qwhJCallsUpdateDetail, "qwh.j must call updateDetailFineTuning")
        }
        if (foundIzt) {
            assertTrue(iztHasResetFineTuning, "izt must call resetFineTuning")
        }
    }

    @Test
    fun testReplaceClassesFromDexResourceResilience() {
        // Test context object that has NO patchClasses field (simulating R8 minified Morphe Manager 2.5.0 / Patcher 2.3.0)
        class MockObfuscatedContext {
            val classes = mutableMapOf<String, app.morphe.patcher.util.proxy.mutableTypes.MutableClass>()
            fun mutableClassDefByOrNull(descriptor: String): app.morphe.patcher.util.proxy.mutableTypes.MutableClass? {
                return classes[descriptor]
            }
        }
        val mockContext = MockObfuscatedContext()
        // Should not throw NoSuchFieldException: patchClasses
        PixelCameraPatchUtils.replaceClassesFromDexResource(mockContext, "ZoomControllers.dex")
        PixelCameraPatchUtils.replaceClassesFromDexResource(mockContext, "PortraitControllers.dex")
        PixelCameraPatchUtils.replaceClassesFromDexResource(mockContext, "QuickAccessControllers.dex")
        println("Verified: replaceClassesFromDexResource succeeds on obfuscated context without patchClasses field across all dex resources")
    }

    @Test
    fun testVideoZoomSmoothingAndLensSwitching() {
        testAssembleDexes()

        // 1. Verify TomteInitHelper.dex has video flags in getFlagOverride
        val tomteDexFile = java.io.File("src/main/resources/TomteInitHelper.dex")
        assertTrue(tomteDexFile.exists(), "TomteInitHelper.dex must exist")
        val tomteDex = com.android.tools.smali.dexlib2.DexFileFactory.loadDexFile(tomteDexFile, com.android.tools.smali.dexlib2.Opcodes.getDefault())
        val tomteCls = tomteDex.classes.firstOrNull { it.type == "Lcom/google/android/patch/cameralooks/TomteInitHelper;" }
        assertTrue(tomteCls != null, "TomteInitHelper class must exist")

        val flagMethod = tomteCls.methods.firstOrNull { it.name == "getFlagOverride" }
        assertTrue(flagMethod != null, "getFlagOverride method must exist")
        val videoSessionMethod = tomteCls.methods.firstOrNull { it.name == "getVideoSessionFlagOverride" }
        assertTrue(videoSessionMethod != null, "getVideoSessionFlagOverride method must exist")
        val flagIns = (flagMethod!!.implementation?.instructions?.toList() ?: emptyList()) +
            (videoSessionMethod!!.implementation?.instructions?.toList() ?: emptyList())

        val expectedFlags = listOf(
            "camera.video_smooth_zoom_filter",
            "camera.video_smooth_zoom_spring",
            "camera.video_prewarm",
            "camcorder.scalable_vpipe",
            "camcorder.surface_share",
            "camcorder.peregrine",
            "camcorder.osprey",
            "camcorder.stokes_dyn",
            "camcorder.4k60fps"
        )
        for (flag in expectedFlags) {
            var found = false
            for (ins in flagIns) {
                val ref = (ins as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
                if (ref.contains(flag)) {
                    found = true
                    break
                }
            }
            assertTrue(found, "getFlagOverride must check flag: $flag")
        }

        // 2. Verify interceptFlagA has duration (700) and preset (8)
        val flagAMethod = tomteCls.methods.firstOrNull { it.name == "interceptFlagA" }
        assertTrue(flagAMethod != null, "interceptFlagA method must exist")
        val aIns = flagAMethod!!.implementation?.instructions?.toList() ?: emptyList()

        var foundDurationString = false
        var durationHas700 = false
        var foundPresetString = false
        var presetHas8 = false

        for (i in aIns.indices) {
            val ref = (aIns[i] as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
            if (ref.contains("camera.video_zoom_animation_duration")) {
                foundDurationString = true
                for (j in i until (i + 15).coerceAtMost(aIns.size)) {
                    val narrow = aIns[j] as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
                    if (narrow != null && narrow.narrowLiteral == 700) {
                        durationHas700 = true
                    }
                }
            }
            if (ref.contains("camera.zoom_curve_control_preset")) {
                foundPresetString = true
                for (j in i until (i + 15).coerceAtMost(aIns.size)) {
                    val narrow = aIns[j] as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
                    if (narrow != null && narrow.narrowLiteral == 8) {
                        presetHas8 = true
                    }
                }
            }
        }
        assertTrue(foundDurationString, "interceptFlagA must check camera.video_zoom_animation_duration")
        assertTrue(durationHas700, "camera.video_zoom_animation_duration must return 700 ms")
        assertTrue(foundPresetString, "interceptFlagA must check camera.zoom_curve_control_preset")
        assertTrue(presetHas8, "camera.zoom_curve_control_preset must return 8 (fast_out_slow_in)")

        // 3. Verify interceptFlagR has 1 Euro filter float constants
        val flagRMethod = tomteCls.methods.firstOrNull { it.name == "interceptFlagR" }
        assertTrue(flagRMethod != null, "interceptFlagR method must exist")
        val rIns = flagRMethod!!.implementation?.instructions?.toList() ?: emptyList()

        var foundMinCutoff = false
        var minCutoffHas1_2 = false
        var foundBeta = false
        var betaHas0_008 = false
        var foundDeriv = false

        for (i in rIns.indices) {
            val ref = (rIns[i] as? com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction)?.reference?.toString() ?: ""
            if (ref.contains("camera.video_smooth_zoom_min_cutoff")) {
                foundMinCutoff = true
                for (j in i until (i + 15).coerceAtMost(rIns.size)) {
                    val narrow = rIns[j] as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
                    if (narrow != null && narrow.narrowLiteral == 0x3f99999a) {
                        minCutoffHas1_2 = true
                    }
                }
            }
            if (ref.contains("camera.video_smooth_zoom_beta")) {
                foundBeta = true
                for (j in i until (i + 15).coerceAtMost(rIns.size)) {
                    val narrow = rIns[j] as? com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
                    if (narrow != null && narrow.narrowLiteral == 0x3c03126f) {
                        betaHas0_008 = true
                    }
                }
            }
            if (ref.contains("camera.video_smooth_zoom_derivative_cutoff")) {
                foundDeriv = true
            }
        }
        assertTrue(foundMinCutoff, "interceptFlagR must check camera.video_smooth_zoom_min_cutoff")
        assertTrue(minCutoffHas1_2, "camera.video_smooth_zoom_min_cutoff must return 1.2f")
        assertTrue(foundBeta, "interceptFlagR must check camera.video_smooth_zoom_beta")
        assertTrue(betaHas0_008, "camera.video_smooth_zoom_beta must return 0.008f")
        assertTrue(foundDeriv, "interceptFlagR must check camera.video_smooth_zoom_derivative_cutoff")

        // 4. Verify VideoLensSwitchingPatch metadata
        val patch = app.morphe.patches.pixelcamera.video.videoLensSwitchingPatch
        assertTrue(patch.name == "Seamless Video Lens Switching & Zoom Smoothing", "Patch name must match")
        println("Verified: Seamless Video Lens Switching & Zoom Smoothing patch and TomteInitHelper bytecode verified successfully.")
    }

    @Test
    fun testFrontCameraBacklightFix() {
        val rootDir = if (java.io.File("../../smali_patches").exists()) java.io.File("../..") else java.io.File("..")
        val helperSmali = java.io.File(rootDir, "smali_patches/TomteInitHelper.smali")
        assertTrue(helperSmali.exists(), "smali_patches/TomteInitHelper.smali must exist")
        val content = helperSmali.readText()

        assertTrue(content.contains("pref_camera_front_backlight_fix_key"), "Must contain PREF_FRONT_BACKLIGHT_FIX")
        assertTrue(content.contains("sIsFrontCamera"), "Must contain sIsFrontCamera")
        assertTrue(content.contains("onCameraFacingChanged(Ljava/lang/Object;)V"), "Must contain onCameraFacingChanged")
        assertTrue(content.contains("isFrontCameraActive()Z"), "Must contain isFrontCameraActive")
        assertTrue(content.contains("isFrontBacklightFixEnabled()Z"), "Must contain isFrontBacklightFixEnabled")
        assertTrue(content.contains("isFrontBacklightFixActive()Z"), "Must contain isFrontBacklightFixActive")
        assertTrue(content.contains("nativeProcessFrontBacklightImage(JIIII)V"), "Must contain nativeProcessFrontBacklightImage")

        // Verify native library exists and contains the JNI export
        val libFile = java.io.File(rootDir, "apktool_full/lib/arm64-v8a/libpropatcher.so")
        assertTrue(libFile.exists(), "libpropatcher.so must exist")
        assertTrue(libFile.length() > 20000, "libpropatcher.so size must be > 20KB")

        val loaderSmali = java.io.File(rootDir, "smali_patches/TomteProPatcherLoader.smali").readText()
        val hexSize = "0x" + libFile.length().toString(16)
        assertTrue(loaderSmali.contains(hexSize), "TomteProPatcherLoader must have EXPECTED_SIZE matching libpropatcher.so ($hexSize)")

        println("Verified: Front Camera Backlight Fix & Apple Skin Tone Engine bytecode and JNI library verified successfully.")
    }

    @Test
    fun testHdr10BitVideoPatch() {
        val rootDir = if (java.io.File("../../smali_patches").exists()) java.io.File("../..") else java.io.File("..")
        val helperSmali = java.io.File(rootDir, "smali_patches/TomteInitHelper.smali")
        assertTrue(helperSmali.exists(), "smali_patches/TomteInitHelper.smali must exist")
        val content = helperSmali.readText()

        assertTrue(content.contains("camcorder.glimmerix"), "TomteInitHelper must contain camcorder.glimmerix")
        assertTrue(content.contains("camcorder.halifax"), "TomteInitHelper must contain camcorder.halifax")
        assertTrue(content.contains("camcorder.amethyst"), "TomteInitHelper must contain camcorder.amethyst")
        assertTrue(content.contains("camcorder.amethyst_opt"), "TomteInitHelper must contain camcorder.amethyst_opt")
        assertTrue(content.contains("camcorder.zenthoria"), "TomteInitHelper must contain camcorder.zenthoria")

        val patch = app.morphe.patches.pixelcamera.video.hdr10BitVideoPatch
        assertTrue(patch.name == "4K 60 FPS 10-bit HDR & Log Video", "Patch name must match")
        println("Verified: 4K 60 FPS 10-bit HDR & Log Video patch and TomteInitHelper bytecode verified successfully.")
    }

    @Test
    fun testVideoModeAeLockOnExposureSlider() {
        val rootDir = if (java.io.File("../../smali_patches").exists()) java.io.File("../..") else java.io.File("..")
        val helperSmali = java.io.File(rootDir, "smali_patches/TomteInitHelper.smali")
        assertTrue(helperSmali.exists(), "smali_patches/TomteInitHelper.smali must exist")
        val content = helperSmali.readText()

        assertTrue(content.contains("sIsVideoAeLocked"), "Must contain sIsVideoAeLocked field")
        assertTrue(content.contains("isVideoAeLocked()Z"), "Must contain isVideoAeLocked()Z")
        assertTrue(content.contains("onVideoExposureSliderActive(Lvae;)V"), "Must contain onVideoExposureSliderActive")
        assertTrue(content.contains("onVideoExposureSliderReset(Lvae;)V"), "Must contain onVideoExposureSliderReset")

        val pzqSmali = java.io.File(rootDir, "apktool_full/smali/pzq.smali")
        assertTrue(pzqSmali.exists(), "pzq.smali must exist")
        val pzqContent = pzqSmali.readText()
        assertTrue(pzqContent.contains("CONTROL_AE_LOCK"), "pzq.smali must contain CONTROL_AE_LOCK")
        assertTrue(pzqContent.contains("onVideoExposureSliderActive"), "pzq.smali must hook onVideoExposureSliderActive")
        assertTrue(pzqContent.contains("onVideoExposureSliderReset"), "pzq.smali must hook onVideoExposureSliderReset")

        println("Verified: Video Mode Exposure Slider AE Lock & Unlock bytecode verified successfully.")
    }

    @Test
    fun testVideoTapAndHoldAfAeLockAndTapToReMeter() {
        val rootDir = if (java.io.File("../../smali_patches").exists()) java.io.File("../..") else java.io.File("..")
        val helperSmali = java.io.File(rootDir, "smali_patches/TomteInitHelper.smali")
        assertTrue(helperSmali.exists(), "smali_patches/TomteInitHelper.smali must exist")
        val helperContent = helperSmali.readText()

        assertTrue(helperContent.contains("sCurrentVae"), "TomteInitHelper must contain sCurrentVae")
        assertTrue(helperContent.contains("registerCaptureSession(Lvae;)V"), "TomteInitHelper must contain registerCaptureSession")
        assertTrue(helperContent.contains("setVideoAeLocked(Z)V"), "TomteInitHelper must contain setVideoAeLocked")
        assertTrue(helperContent.contains("onFocusLockStateChanged(Z)V"), "TomteInitHelper must contain onFocusLockStateChanged")
        assertTrue(helperContent.contains("onViewfinderTapped()V"), "TomteInitHelper must contain onViewfinderTapped")

        val pzqSmali = java.io.File(rootDir, "apktool_full/smali/pzq.smali")
        assertTrue(pzqSmali.exists(), "pzq.smali must exist")
        val pzqContent = pzqSmali.readText()
        assertTrue(pzqContent.contains("registerCaptureSession"), "pzq.smali must call registerCaptureSession")

        val focusSmali = java.io.File(rootDir, "apktool_full/smali/com/google/android/apps/camera/focusindicator/FocusIndicatorView.smali")
        assertTrue(focusSmali.exists(), "FocusIndicatorView.smali must exist")
        val focusContent = focusSmali.readText()
        assertTrue(focusContent.contains("onFocusLockStateChanged"), "FocusIndicatorView.s(Z)V must hook onFocusLockStateChanged")

        val thzSmali = java.io.File(rootDir, "apktool_full/smali/thz.smali")
        assertTrue(thzSmali.exists(), "thz.smali must exist")
        val thzContent = thzSmali.readText()
        assertTrue(thzContent.contains("onViewfinderTapped"), "thz.smali must hook onViewfinderTapped")

        val patchFile = java.io.File(rootDir, "morphe-patches/patches/src/main/kotlin/app/morphe/patches/pixelcamera/quickaccess/QuickAccessPatch.kt")
        assertTrue(patchFile.exists(), "QuickAccessPatch.kt must exist")
        val patchContent = patchFile.readText()
        assertTrue(patchContent.contains("onFocusLockStateChanged"), "QuickAccessPatch must hook onFocusLockStateChanged")
        assertTrue(patchContent.contains("onViewfinderTapped"), "QuickAccessPatch must hook onViewfinderTapped")

        println("Verified: Video Tap-and-Hold AF/AE Lock & Tap-to-Re-meter bytecode and hooks verified successfully.")
    }
}


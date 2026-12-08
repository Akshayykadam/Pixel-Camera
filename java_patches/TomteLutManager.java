package com.google.android.patch.cameralooks;

import android.content.ContentResolver;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.provider.OpenableColumns;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;

/**
 * Manages user-imported .cube 3D LUT presets, native synchronization,
 * and offline/online Looks preview thumbnail generation.
 */
public final class TomteLutManager {

    public static final int BASE_LOOK_ID = 100;
    public static final int MAX_SLOTS = 20;
    public static final int SCENE_COUNT = 6;
    private static final int MIN_CUBE_SIZE = 2;
    private static final int MAX_CUBE_SIZE = 65;
    private static final int INTENSITY_STEPS = 10;
    public static final int SORT_NAME_ASC = 0;
    public static final int SORT_NAME_DESC = 1;
    public static final int SORT_NEWEST = 2;
    public static final int SORT_OLDEST = 3;
    public static final int SORT_CUSTOMIZED = 4;
    private static final int BIN_MAGIC = 0x544C5533;
    private static final int BIN_VERSION = 1;
    private static final String PREFS_NAME = "tomte_user_luts";
    private static final String KEY_LUTS_JSON = "luts_json";

    private static volatile Context sAppContext;
    private static volatile boolean sInitialized;
    private static volatile boolean sNativeSynced;
    private static volatile boolean sSyncingNative;
    private static volatile boolean sDirtyForUi;
    private static final List<LutEntry> sEntries = new ArrayList<>();
    private static long sLastPreviewVersion;
    private static final ExecutorService PREVIEW_EXECUTOR = Executors.newSingleThreadExecutor();
    private static final ExecutorService SLIDER_SAVE_EXECUTOR = Executors.newSingleThreadExecutor();
    private static volatile int sSliderSaveGen;
    private static final Map<Integer, Long> sPendingPreviews = new HashMap<>();
    private static final boolean[] sBaseDownloadAttempted = new boolean[SCENE_COUNT];
    private static final WeakHashMap<Object, IdentityHashMap<Object, Object>> sFallbackLookMaps =
            new WeakHashMap<>();

    public static final class LutEntry {
        public final int id;
        public String name;
        public final int size;
        public float intensity;
        private float liveIntensity;
        public float halation;
        public float fade;
        public float vignette;
        private float liveHalation;
        private float liveFade;
        private float liveVignette;
        public float contrast;
        public float shadows;
        public float highlights;
        public float vibrance;
        public float tint;
        public float warmth;
        public float sharpness = 1.0f;
        public float grain;
        public final float[] domainMin;
        public final float[] domainMax;
        public long version;
        public long createdAt;
        public int accentRgb;

        LutEntry(int id, String name, int size, float intensity,
                 float[] domainMin, float[] domainMax, long version, int accentRgb) {
            this.id = id;
            this.name = name;
            this.size = size;
            this.intensity = intensity;
            this.liveIntensity = intensity;
            this.domainMin = domainMin;
            this.domainMax = domainMax;
            this.version = version;
            this.createdAt = id;
            this.accentRgb = accentRgb;
        }

        void copyTuningFrom(LutEntry src) {
            this.createdAt = src.createdAt;
            this.intensity = src.intensity;
            this.liveIntensity = src.liveIntensity;
            this.halation = src.halation;
            this.fade = src.fade;
            this.vignette = src.vignette;
            this.liveHalation = src.liveHalation;
            this.liveFade = src.liveFade;
            this.liveVignette = src.liveVignette;
            this.contrast = src.contrast;
            this.shadows = src.shadows;
            this.highlights = src.highlights;
            this.vibrance = src.vibrance;
            this.tint = src.tint;
            this.warmth = src.warmth;
            this.sharpness = src.sharpness;
            this.grain = src.grain;
        }
    }

    public static final class ParsedCube {
        public final String title;
        public final int size;
        public final float[] domainMin;
        public final float[] domainMax;
        public final float[] rgbData;

        ParsedCube(String title, int size, float[] domainMin, float[] domainMax, float[] rgbData) {
            this.title = title;
            this.size = size;
            this.domainMin = domainMin;
            this.domainMax = domainMax;
            this.rgbData = rgbData;
        }
    }

    private TomteLutManager() {}

    public static native boolean nativeSetUserLut(
            int lookId, int size, float[] domainMin, float[] domainMax, float intensity, float[] rgbData);

    public static native void nativeClearUserLut(int lookId);

    public static native void nativeSetUserLutIntensity(int lookId, float intensity);

    public static native void nativeSetUserLutPolish(
            int lookId, float halation, float fade, float vignette);

    private static native boolean nativeGradePreviewPixels(int lookId, int[] pixels, int count,
                                                            float intensity);

    private static native boolean nativeGradePreviewPixelsPolished(
            int lookId, int[] pixels, int width, int height,
            float intensity, float halation, float fade, float vignette);

    public static boolean isUserLutId(int lookId) {
        return lookId >= BASE_LOOK_ID && lookId < BASE_LOOK_ID + MAX_SLOTS;
    }

    public static boolean consumeDirtyForUi() {
        boolean was = sDirtyForUi;
        sDirtyForUi = false;
        return was;
    }

    public static void markDirtyForUi() {
        sDirtyForUi = true;
    }

    public static synchronized void ensureInitialized(Context ctx) {
        if (ctx != null) {
            Context app = ctx.getApplicationContext();
            if (app != null) {
                sAppContext = app;
            }
        }
        Context useCtx = sAppContext;
        if (useCtx == null) return;
        if (sInitialized && sNativeSynced) return;
        if (!sInitialized) {
            loadMetadataLocked(useCtx);
            sInitialized = true;
        }
        if (!sSyncingNative) {
            syncAllToNativeLocked(useCtx);
        }
    }

    public static void syncIfContextAvailable() {
        if (sNativeSynced || sSyncingNative) return;
        Context ctx = sAppContext;
        if (ctx != null) {
            ensureInitialized(ctx);
        }
    }

    private static Context resolveAppContext() {
        if (sAppContext != null) return sAppContext;
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object app = at.getMethod("currentApplication").invoke(null);
            if (app instanceof Context) {
                sAppContext = ((Context) app).getApplicationContext();
                return sAppContext;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static void ensureBootstrapped() {
        Context ctx = resolveAppContext();
        if (ctx != null && !sInitialized) {
            ensureInitialized(ctx);
        }
    }

    public static synchronized List<LutEntry> getEntriesSnapshot() {
        ensureBootstrapped();
        List<LutEntry> copy = new ArrayList<>(sEntries.size());
        for (LutEntry e : sEntries) {
            LutEntry copyEntry = new LutEntry(e.id, e.name, e.size, e.intensity,
                    e.domainMin.clone(), e.domainMax.clone(), e.version, e.accentRgb);
            copyEntry.copyTuningFrom(e);
            copy.add(copyEntry);
        }
        return copy;
    }

    public static synchronized int[] getIdsSnapshot() {
        ensureBootstrapped();
        int[] ids = new int[sEntries.size()];
        for (int i = 0; i < sEntries.size(); i++) {
            ids[i] = sEntries.get(i).id;
        }
        return ids;
    }

    public static synchronized boolean hasEntry(int lookId) {
        ensureBootstrapped();
        return findEntryLocked(lookId) != null;
    }

    public static synchronized String getLookName(int lookId) {
        ensureBootstrapped();
        LutEntry e = findEntryLocked(lookId);
        return e != null ? e.name : "Custom LUT";
    }

    public static synchronized int getAccentColor(int lookId) {
        ensureBootstrapped();
        LutEntry e = findEntryLocked(lookId);
        return e != null ? e.accentRgb : 0xFFA8C7FA;
    }

    public static synchronized Uri getPreviewUri(int lookId, int sceneIdx) {
        ensureBootstrapped();
        Context ctx = sAppContext;
        int clampedScene = (sceneIdx < 0 || sceneIdx >= SCENE_COUNT) ? 0 : sceneIdx;
        LutEntry e = findEntryLocked(lookId);
        if (ctx != null && e != null) {
            File file = previewFile(ctx, e.id, e.version, clampedScene);
            if (file.exists()) {
                return Uri.fromFile(file);
            }
            enqueuePreviewsLocked(ctx, e);
        }
        return Uri.parse("https://www.gstatic.com/aiux/gca/sauce/v1/sauce_onboarding_"
                + clampedScene + "_s0.jpeg");
    }

    public static ParsedCube parseCubeUri(Context ctx, Uri uri) throws IOException {
        String displayName = queryDisplayName(ctx, uri);
        ContentResolver cr = ctx.getContentResolver();
        try (InputStream is = cr.openInputStream(uri)) {
            if (is == null) throw new IOException("Cannot open selected file.");
            return parseCubeStream(is, displayName);
        }
    }

    public static synchronized LutEntry commitParsedCube(Context ctx, ParsedCube parsed, String customName) throws IOException {
        ensureInitialized(ctx);
        if (sEntries.size() >= MAX_SLOTS) {
            throw new IOException("Maximum of " + MAX_SLOTS + " user 3D LUTs reached.");
        }
        int freeId = -1;
        for (int candidate = BASE_LOOK_ID; candidate < BASE_LOOK_ID + MAX_SLOTS; candidate++) {
            if (findEntryLocked(candidate) == null) {
                freeId = candidate;
                break;
            }
        }
        if (freeId < 0) {
            throw new IOException("No free custom LUT slots remaining.");
        }

        String finalName = customName != null ? customName.trim() : "";
        if (finalName.isEmpty()) {
            finalName = parsed.title != null ? parsed.title.trim() : "Custom LUT";
        }
        if (finalName.isEmpty()) finalName = "Custom LUT";
        if (finalName.length() > 28) finalName = finalName.substring(0, 28);

        float[] data = parsed.rgbData;
        int accent = computeAccentColor(parsed.size, data);
        LutEntry entry = new LutEntry(
                freeId, finalName, parsed.size, 1.0f,
                parsed.domainMin.clone(), parsed.domainMax.clone(), nextPreviewVersionLocked(), accent);
        entry.createdAt = System.currentTimeMillis();

        boolean saved = false;
        try {
            writeBinaryLut(ctx, entry, data);
            sEntries.add(entry);
            saveMetadataLocked(ctx);
            saved = true;
        } finally {
            if (!saved) {
                sEntries.remove(entry);
                binFile(ctx, freeId).delete();
            }
        }
        if (!pushSlotToNativeSafe(entry, data)) sNativeSynced = false;
        enqueuePreviewsLocked(ctx.getApplicationContext(), entry);
        sDirtyForUi = true;
        return entry;
    }

    public static LutEntry importCubeUri(Context ctx, Uri uri) throws IOException {
        ParsedCube parsed = parseCubeUri(ctx, uri);
        return commitParsedCube(ctx, parsed, null);
    }

    public static synchronized float getIntensityStep(int lookId) {
        ensureBootstrapped();
        LutEntry e = findEntryLocked(lookId);
        return e == null ? INTENSITY_STEPS : clampIntensityStep(e.liveIntensity * INTENSITY_STEPS);
    }

    public static String formatIntensityLevel(float level) {
        return String.valueOf(clampIntensityStep(level));
    }

    private static int clampIntensityStep(float step) {
        return Math.max(0, Math.min(INTENSITY_STEPS, Math.round(step)));
    }

    public static synchronized void setIntensityStep(Context ctx, int lookId, float step,
                                                     boolean commit) throws IOException {
        Context useCtx = (ctx != null) ? ctx : resolveAppContext();
        if (useCtx != null) ensureInitialized(useCtx);
        LutEntry e = findEntryLocked(lookId);
        if (e == null || Float.isNaN(step)) return;
        float clamped = clampIntensityStep(step) / (float) INTENSITY_STEPS;
        if (!commit || clamped == e.intensity) {
            applyLiveIntensityLocked(e, clamped);
            return;
        }
        try {
            if (useCtx == null) throw new IOException("Could not save look intensity.");
            updateIntensity(useCtx, lookId, clamped, true);
        } catch (IOException ex) {
            applyLiveIntensityLocked(e, e.intensity);
            throw ex;
        }
    }

    private static void applyLiveIntensityLocked(LutEntry entry, float intensity) {
        entry.liveIntensity = intensity;
        try {
            nativeSetUserLutIntensity(entry.id, intensity);
        } catch (Throwable ignored) {}
    }

    public static synchronized float getPolishStep(int lookId, int kind) {
        ensureBootstrapped();
        LutEntry e = findEntryLocked(lookId);
        if (e == null) return 0.0f;
        float val = (kind == 0) ? e.liveHalation : (kind == 1 ? e.liveFade : e.liveVignette);
        return clampIntensityStep(val * INTENSITY_STEPS);
    }

    public static synchronized void setPolishStep(Context ctx, int lookId, int kind, float step,
                                                  boolean commit) throws IOException {
        Context useCtx = (ctx != null) ? ctx : resolveAppContext();
        if (useCtx != null) ensureInitialized(useCtx);
        LutEntry e = findEntryLocked(lookId);
        if (e == null || Float.isNaN(step)) return;
        float clamped = clampIntensityStep(step) / (float) INTENSITY_STEPS;
        float prevCommitted = (kind == 0) ? e.halation : (kind == 1 ? e.fade : e.vignette);
        if (kind == 0) e.liveHalation = clamped;
        else if (kind == 1) e.liveFade = clamped;
        else e.liveVignette = clamped;
        applyLivePolishLocked(e);
        if (!commit || clamped == prevCommitted) return;

        long prevVer = e.version;
        if (kind == 0) e.halation = clamped;
        else if (kind == 1) e.fade = clamped;
        else e.vignette = clamped;
        e.version = nextPreviewVersionLocked();
        try {
            if (useCtx == null) throw new IOException("Could not save look settings.");
            saveMetadataLocked(useCtx);
        } catch (IOException ex) {
            if (kind == 0) {
                e.halation = prevCommitted;
                e.liveHalation = prevCommitted;
            } else if (kind == 1) {
                e.fade = prevCommitted;
                e.liveFade = prevCommitted;
            } else {
                e.vignette = prevCommitted;
                e.liveVignette = prevCommitted;
            }
            e.version = prevVer;
            applyLivePolishLocked(e);
            throw ex;
        }
        deletePreviewsForId(useCtx, lookId);
        enqueuePreviewsLocked(useCtx.getApplicationContext(), e);
        sDirtyForUi = true;
    }

    public static synchronized void updateIntensity(Context ctx, int lookId, float intensity,
                                                    boolean rebuildPreviews) throws IOException {
        ensureInitialized(ctx);
        LutEntry e = findEntryLocked(lookId);
        if (e == null || Float.isNaN(intensity)) return;
        float clamped = Math.max(0.0f, Math.min(1.0f, intensity));
        float previousIntensity = e.intensity;
        long previousVersion = e.version;
        e.intensity = clamped;
        if (rebuildPreviews) e.version = nextPreviewVersionLocked();
        try {
            saveMetadataLocked(ctx);
        } catch (IOException ex) {
            e.intensity = previousIntensity;
            e.version = previousVersion;
            throw ex;
        }
        applyLiveIntensityLocked(e, clamped);
        if (rebuildPreviews) {
            deletePreviewsForId(ctx, lookId);
            enqueuePreviewsLocked(ctx.getApplicationContext(), e);
            sDirtyForUi = true;
        }
    }

    public static synchronized void updatePresetPolish(Context ctx, int lookId, float intensity,
                                                         float halation, float fade, float vignette)
            throws IOException {
        ensureInitialized(ctx);
        LutEntry e = findEntryLocked(lookId);
        if (e == null) return;
        float prevInt = e.intensity, prevHalo = e.halation, prevFade = e.fade, prevVig = e.vignette;
        long prevVer = e.version;

        e.intensity = clamp01Or(intensity, prevInt);
        e.halation = clamp01Or(halation, prevHalo);
        e.fade = clamp01Or(fade, prevFade);
        e.vignette = clamp01Or(vignette, prevVig);
        e.liveHalation = e.halation;
        e.liveFade = e.fade;
        e.liveVignette = e.vignette;
        e.version = nextPreviewVersionLocked();
        try {
            saveMetadataLocked(ctx);
        } catch (IOException ex) {
            e.intensity = prevInt;
            e.halation = prevHalo;
            e.fade = prevFade;
            e.vignette = prevVig;
            e.version = prevVer;
            throw ex;
        }
        applyLiveIntensityLocked(e, e.intensity);
        applyLivePolishLocked(e);
        deletePreviewsForId(ctx, lookId);
        enqueuePreviewsLocked(ctx.getApplicationContext(), e);
        sDirtyForUi = true;
    }

    private static void applyLivePolishLocked(LutEntry entry) {
        try {
            nativeSetUserLutPolish(entry.id, entry.liveHalation, entry.liveFade, entry.liveVignette);
        } catch (Throwable ignored) {}
    }

    public static synchronized float[] getPresetSliders(int lookId) {
        if (!isUserLutId(lookId)) return null;
        ensureBootstrapped();
        LutEntry e = findEntryLocked(lookId);
        if (e == null) return null;
        return new float[]{
                e.contrast, e.shadows, e.highlights,
                e.vibrance, e.tint, e.warmth,
                e.sharpness, e.grain
        };
    }

    public static synchronized void savePresetSlidersAsync(
            final int lookId, float contrast, float shadows, float highlights,
            float vibrance, float tint, float warmth, float sharpness, float grain) {
        if (!isUserLutId(lookId)) return;
        ensureBootstrapped();
        LutEntry e = findEntryLocked(lookId);
        if (e == null) return;
        float nc = clampSignedOr(contrast, e.contrast);
        float ns = clampSignedOr(shadows, e.shadows);
        float nh = clampSignedOr(highlights, e.highlights);
        float nv = clampSignedOr(vibrance, e.vibrance);
        float nt = clampSignedOr(tint, e.tint);
        float nw = clampSignedOr(warmth, e.warmth);
        float nsh = Float.isNaN(sharpness) ? e.sharpness : Math.max(0.0f, Math.min(2.0f, sharpness));
        float ng = clamp01Or(grain, e.grain);
        if (nc == e.contrast && ns == e.shadows && nh == e.highlights
                && nv == e.vibrance && nt == e.tint && nw == e.warmth
                && nsh == e.sharpness && ng == e.grain) {
            return;
        }
        e.contrast = nc;
        e.shadows = ns;
        e.highlights = nh;
        e.vibrance = nv;
        e.tint = nt;
        e.warmth = nw;
        e.sharpness = nsh;
        e.grain = ng;

        final int token = ++sSliderSaveGen;
        final Context appCtx = resolveAppContext();
        if (appCtx == null) return;
        SLIDER_SAVE_EXECUTOR.execute(() -> {
            try {
                Thread.sleep(280);
            } catch (InterruptedException ignored) {}
            if (sSliderSaveGen != token) return;
            synchronized (TomteLutManager.class) {
                if (sSliderSaveGen != token) return;
                try {
                    saveMetadataLocked(appCtx);
                } catch (IOException ignored) {}
            }
        });
    }

    private static float clamp01Or(float v, float fallback) {
        return Float.isNaN(v) ? fallback : clamp01(v);
    }

    private static float clampSignedOr(float v, float fallback) {
        return Float.isNaN(v) ? fallback : Math.max(-1.0f, Math.min(1.0f, v));
    }

    public static synchronized void renameEntry(Context ctx, int lookId, String newName) throws IOException {
        ensureInitialized(ctx);
        LutEntry e = findEntryLocked(lookId);
        if (e == null || newName == null) return;
        String trimmed = newName.trim();
        if (trimmed.isEmpty()) return;
        if (trimmed.length() > 28) trimmed = trimmed.substring(0, 28);
        String previousName = e.name;
        e.name = trimmed;
        try {
            saveMetadataLocked(ctx);
        } catch (IOException ex) {
            e.name = previousName;
            throw ex;
        }
        sDirtyForUi = true;
    }

    public static synchronized boolean reorderEntries(Context ctx, int[] orderedIds) throws IOException {
        ensureInitialized(ctx);
        if (orderedIds == null || sEntries.size() < 2) return false;
        List<LutEntry> prev = new ArrayList<>(sEntries);
        Map<Integer, LutEntry> byId = new HashMap<>();
        for (LutEntry e : sEntries) {
            byId.put(e.id, e);
        }
        List<LutEntry> reordered = new ArrayList<>(sEntries.size());
        for (int id : orderedIds) {
            LutEntry e = byId.remove(id);
            if (e != null) reordered.add(e);
        }
        for (LutEntry leftover : prev) {
            if (byId.remove(leftover.id) != null) reordered.add(leftover);
        }
        boolean changed = reordered.size() == prev.size();
        if (changed) {
            boolean anyDiff = false;
            for (int i = 0; i < prev.size(); i++) {
                if (prev.get(i).id != reordered.get(i).id) {
                    anyDiff = true;
                    break;
                }
            }
            if (!anyDiff) return false;
        }
        sEntries.clear();
        sEntries.addAll(reordered);
        try {
            saveMetadataLocked(ctx);
        } catch (IOException ex) {
            sEntries.clear();
            sEntries.addAll(prev);
            throw ex;
        }
        sDirtyForUi = true;
        return true;
    }

    public static synchronized boolean moveEntry(Context ctx, int lookId, int delta) throws IOException {
        ensureInitialized(ctx);
        int idx = -1;
        for (int i = 0; i < sEntries.size(); i++) {
            if (sEntries.get(i).id == lookId) {
                idx = i;
                break;
            }
        }
        int target = idx + delta;
        if (idx < 0 || target < 0 || target >= sEntries.size() || target == idx) {
            return false;
        }
        Collections.swap(sEntries, idx, target);
        try {
            saveMetadataLocked(ctx);
        } catch (IOException ex) {
            Collections.swap(sEntries, idx, target);
            throw ex;
        }
        sDirtyForUi = true;
        return true;
    }

    public static synchronized void sortEntries(Context ctx, final int mode) throws IOException {
        ensureInitialized(ctx);
        if (sEntries.size() < 2) return;
        List<LutEntry> prev = new ArrayList<>(sEntries);
        Collections.sort(sEntries, new Comparator<LutEntry>() {
            @Override
            public int compare(LutEntry a, LutEntry b) {
                switch (mode) {
                    case SORT_NAME_DESC:
                        return String.CASE_INSENSITIVE_ORDER.compare(b.name, a.name);
                    case SORT_NEWEST: {
                        int c = Long.compare(b.createdAt, a.createdAt);
                        return c != 0 ? c : Integer.compare(b.id, a.id);
                    }
                    case SORT_OLDEST: {
                        int c = Long.compare(a.createdAt, b.createdAt);
                        return c != 0 ? c : Integer.compare(a.id, b.id);
                    }
                    case SORT_CUSTOMIZED: {
                        int ca = isEntryCustomized(a) ? 1 : 0;
                        int cb = isEntryCustomized(b) ? 1 : 0;
                        if (ca != cb) return Integer.compare(cb, ca);
                        return String.CASE_INSENSITIVE_ORDER.compare(a.name, b.name);
                    }
                    case SORT_NAME_ASC:
                    default:
                        return String.CASE_INSENSITIVE_ORDER.compare(a.name, b.name);
                }
            }
        });
        try {
            saveMetadataLocked(ctx);
        } catch (IOException ex) {
            sEntries.clear();
            sEntries.addAll(prev);
            throw ex;
        }
        sDirtyForUi = true;
    }

    private static boolean isEntryCustomized(LutEntry e) {
        return Math.round(e.intensity * 100.0f) != 100
                || e.halation > 0.01f
                || e.fade > 0.01f
                || e.vignette > 0.01f
                || Math.abs(e.contrast) > 0.01f
                || Math.abs(e.shadows) > 0.01f
                || Math.abs(e.highlights) > 0.01f
                || Math.abs(e.vibrance) > 0.01f
                || Math.abs(e.tint) > 0.01f
                || Math.abs(e.warmth) > 0.01f
                || Math.abs(e.sharpness - 1.0f) > 0.02f
                || e.grain > 0.01f;
    }

    public static synchronized void deleteEntry(Context ctx, int lookId) throws IOException {
        ensureInitialized(ctx);
        LutEntry entry = findEntryLocked(lookId);
        if (entry == null) return;
        int index = sEntries.indexOf(entry);
        sEntries.remove(index);
        try {
            saveMetadataLocked(ctx);
        } catch (IOException ex) {
            sEntries.add(index, entry);
            throw ex;
        }
        File bin = binFile(ctx, lookId);
        if (bin.exists()) bin.delete();
        deletePreviewsForId(ctx, lookId);
        try {
            nativeClearUserLut(lookId);
        } catch (Throwable ignored) {}
        sDirtyForUi = true;
    }

    public static ParsedCube parseCubeStream(InputStream is, String fallbackName) throws IOException {
        BufferedReader reader = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8), 32768);
        String title = null;
        int size = -1;
        float[] domMin = new float[]{0.0f, 0.0f, 0.0f};
        float[] domMax = new float[]{1.0f, 1.0f, 1.0f};
        float[] data = null;
        int floatCursor = 0;
        int expectedFloats = 0;

        String line;
        while ((line = reader.readLine()) != null) {
            int hash = line.indexOf('#');
            if (hash >= 0) line = line.substring(0, hash);
            line = line.trim();
            if (line.isEmpty()) continue;

            char first = line.charAt(0);
            if ((first >= '0' && first <= '9') || first == '-' || first == '+' || first == '.') {
                if (size < MIN_CUBE_SIZE) {
                    throw new IOException("Cube data encountered before LUT_3D_SIZE.");
                }
                if (data == null) {
                    expectedFloats = size * size * size * 3;
                    data = new float[expectedFloats];
                }
                floatCursor = parseThreeFloats(line, data, floatCursor, expectedFloats);
                continue;
            }

            if (line.startsWith("TITLE")) {
                String rest = line.substring(5).trim();
                if (rest.startsWith("\"") && rest.endsWith("\"") && rest.length() >= 2) {
                    rest = rest.substring(1, rest.length() - 1).trim();
                }
                if (!rest.isEmpty()) title = rest;
            } else if (line.startsWith("LUT_1D_SIZE")) {
                throw new IOException("1D .cube LUTs are not supported. Select a 3D LUT (LUT_3D_SIZE).");
            } else if (line.startsWith("LUT_3D_SIZE")) {
                if (size != -1) throw new IOException("Duplicate LUT_3D_SIZE in .cube file.");
                String[] parts = line.split("\\s+");
                if (parts.length != 2 || !parts[0].equals("LUT_3D_SIZE")) {
                    throw new IOException("Invalid LUT_3D_SIZE line.");
                }
                try {
                    size = Integer.parseInt(parts[1]);
                } catch (NumberFormatException ex) {
                    throw new IOException("Invalid LUT_3D_SIZE line.", ex);
                }
                if (size < MIN_CUBE_SIZE || size > MAX_CUBE_SIZE) {
                    throw new IOException("Unsupported 3D LUT size " + size + " (must be 2..65).");
                }
            } else if (line.startsWith("DOMAIN_MIN")) {
                parseDomainTriple(line.substring(10), domMin);
            } else if (line.startsWith("DOMAIN_MAX")) {
                parseDomainTriple(line.substring(10), domMax);
            }
        }

        if (size < MIN_CUBE_SIZE || data == null) {
            throw new IOException("No valid LUT_3D_SIZE table found in file.");
        }
        expectedFloats = size * size * size * 3;
        if (data.length != expectedFloats || floatCursor != expectedFloats) {
            throw new IOException("Expected " + (expectedFloats / 3) + " RGB entries for size "
                    + size + ", found " + (floatCursor / 3) + ".");
        }
        String finalName = cleanDisplayTitle(title != null ? title : fallbackName);
        return new ParsedCube(finalName, size, domMin, domMax, data);
    }

    private static int parseThreeFloats(String line, float[] out, int cursor, int limit) throws IOException {
        int len = line.length();
        int idx = 0;
        for (int c = 0; c < 3; c++) {
            while (idx < len && line.charAt(idx) <= ' ') idx++;
            if (idx >= len) throw new IOException("Malformed RGB row: " + line);
            int start = idx;
            while (idx < len && line.charAt(idx) > ' ') idx++;
            if (cursor >= limit) {
                throw new IOException("Too many RGB entries in .cube LUT.");
            }
            float val;
            try {
                val = Float.parseFloat(line.substring(start, idx));
            } catch (NumberFormatException e) {
                throw new IOException("Invalid float in .cube LUT: " + line.substring(start, idx));
            }
            if (Float.isNaN(val) || Float.isInfinite(val)) val = 0.0f;
            out[cursor++] = val;
        }
        return cursor;
    }

    private static void parseDomainTriple(String rest, float[] dst) throws IOException {
        String[] parts = rest.trim().split("\\s+");
        if (parts.length < 3) return;
        try {
            dst[0] = Float.parseFloat(parts[0]);
            dst[1] = Float.parseFloat(parts[1]);
            dst[2] = Float.parseFloat(parts[2]);
        } catch (NumberFormatException e) {
            throw new IOException("Invalid DOMAIN line: " + rest);
        }
    }

    private static String cleanDisplayTitle(String raw) {
        String s = raw == null ? "" : raw.trim();
        if (s.toLowerCase().endsWith(".cube")) {
            s = s.substring(0, s.length() - 5).trim();
        }
        s = s.replace('_', ' ');
        if (s.isEmpty()) s = "Custom LUT";
        if (s.length() > 28) s = s.substring(0, 28).trim();
        return s;
    }

    private static String queryDisplayName(Context ctx, Uri uri) {
        try (Cursor cursor = ctx.getContentResolver().query(
                uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null)) {
            if (cursor != null && cursor.moveToFirst()) {
                int col = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (col >= 0) {
                    String name = cursor.getString(col);
                    if (name != null && !name.isEmpty()) return name;
                }
            }
        } catch (Throwable ignored) {}
        String last = uri.getLastPathSegment();
        return last != null ? last : "Custom LUT";
    }

    private static int computeAccentColor(int size, float[] rgbData) {
        int r = Math.min(size - 1, Math.round(0.75f * (size - 1)));
        int g = Math.min(size - 1, Math.round(0.55f * (size - 1)));
        int b = Math.min(size - 1, Math.round(0.35f * (size - 1)));
        int idx = ((b * size + g) * size + r) * 3;
        int rr = clampByte(Math.round(rgbData[idx] * 255.0f));
        int gg = clampByte(Math.round(rgbData[idx + 1] * 255.0f));
        int bb = clampByte(Math.round(rgbData[idx + 2] * 255.0f));
        return 0xFF000000 | (rr << 16) | (gg << 8) | bb;
    }

    private static int clampByte(int v) {
        return v < 0 ? 0 : (v > 255 ? 255 : v);
    }

    private static LutEntry findEntryLocked(int lookId) {
        for (LutEntry e : sEntries) {
            if (e.id == lookId) return e;
        }
        return null;
    }

    private static File lutDir(Context ctx) {
        File dir = new File(ctx.getFilesDir(), "user_luts");
        if (!dir.exists()) dir.mkdirs();
        return dir;
    }

    private static File binFile(Context ctx, int lookId) {
        return new File(lutDir(ctx), "lut_" + lookId + ".bin");
    }

    private static File previewFile(Context ctx, int lookId, long version, int scene) {
        return new File(ctx.getCacheDir(), "user_luts/previews/lut_" + lookId + "_v" + version + "_s" + scene + ".jpg");
    }

    private static void deletePreviewsForId(Context ctx, int lookId) {
        File[] files = new File(ctx.getCacheDir(), "user_luts/previews").listFiles();
        if (files == null) return;
        String prefix = "lut_" + lookId + "_";
        for (File f : files) {
            if (f.getName().startsWith(prefix)) f.delete();
        }
    }

    private static long nextPreviewVersionLocked() {
        sLastPreviewVersion = Math.max(System.currentTimeMillis(), sLastPreviewVersion + 1);
        return sLastPreviewVersion;
    }

    private static void writeBinaryLut(Context ctx, LutEntry entry, float[] rgb) throws IOException {
        File outFile = binFile(ctx, entry.id);
        int floatCount = entry.size * entry.size * entry.size * 3;
        ByteBuffer buf = ByteBuffer.allocate(floatCount * 4).order(ByteOrder.LITTLE_ENDIAN);
        buf.asFloatBuffer().put(rgb, 0, floatCount);
        try (DataOutputStream dos = new DataOutputStream(
                new BufferedOutputStream(new FileOutputStream(outFile), 32768))) {
            dos.writeInt(BIN_MAGIC);
            dos.writeInt(BIN_VERSION);
            dos.writeInt(entry.size);
            for (int c = 0; c < 3; c++) dos.writeFloat(entry.domainMin[c]);
            for (int c = 0; c < 3; c++) dos.writeFloat(entry.domainMax[c]);
            dos.write(buf.array());
        }
    }

    private static float[] readBinaryLut(Context ctx, LutEntry entry) throws IOException {
        File inFile = binFile(ctx, entry.id);
        if (!inFile.exists()) return null;
        try (DataInputStream dis = new DataInputStream(
                new BufferedInputStream(new FileInputStream(inFile), 32768))) {
            int magic = dis.readInt();
            int ver = dis.readInt();
            int size = dis.readInt();
            if (magic != BIN_MAGIC || ver != BIN_VERSION || size != entry.size) return null;
            for (int c = 0; c < 3; c++) entry.domainMin[c] = dis.readFloat();
            for (int c = 0; c < 3; c++) entry.domainMax[c] = dis.readFloat();
            int floatCount = size * size * size * 3;
            byte[] raw = new byte[floatCount * 4];
            dis.readFully(raw);
            float[] floats = new float[floatCount];
            FloatBuffer fb = ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN).asFloatBuffer();
            fb.get(floats);
            return floats;
        }
    }

    private static void loadMetadataLocked(Context ctx) {
        sEntries.clear();
        SharedPreferences prefs = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        String json = prefs.getString(KEY_LUTS_JSON, "[]");
        try {
            JSONArray arr = new JSONArray(json);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                int id = o.optInt("id", -1);
                if (!isUserLutId(id)) continue;
                String name = o.optString("name", "Custom LUT");
                int size = o.optInt("size", 0);
                if (size < MIN_CUBE_SIZE || size > MAX_CUBE_SIZE) continue;
                float intensity = (float) o.optDouble("intensity", 1.0);
                long version = o.optLong("version", 1L);
                long createdAt = o.optLong("createdAt", id);
                int accent = o.optInt("accent", 0xFFA8C7FA);
                float[] dmin = readFloatArray(o.optJSONArray("domMin"), 0.0f);
                float[] dmax = readFloatArray(o.optJSONArray("domMax"), 1.0f);
                LutEntry entry = new LutEntry(id, name, size, intensity, dmin, dmax, version, accent);
                entry.createdAt = createdAt;
                entry.halation = clamp01Or((float) o.optDouble("halation", 0.0), 0.0f);
                entry.fade = clamp01Or((float) o.optDouble("fade", 0.0), 0.0f);
                entry.vignette = clamp01Or((float) o.optDouble("vignette", 0.0), 0.0f);
                entry.liveHalation = entry.halation;
                entry.liveFade = entry.fade;
                entry.liveVignette = entry.vignette;
                entry.contrast = clampSignedOr((float) o.optDouble("contrast", 0.0), 0.0f);
                entry.shadows = clampSignedOr((float) o.optDouble("shadows", 0.0), 0.0f);
                entry.highlights = clampSignedOr((float) o.optDouble("highlights", 0.0), 0.0f);
                entry.vibrance = clampSignedOr((float) o.optDouble("vibrance", 0.0), 0.0f);
                entry.tint = clampSignedOr((float) o.optDouble("tint", 0.0), 0.0f);
                entry.warmth = clampSignedOr((float) o.optDouble("warmth", 0.0), 0.0f);
                entry.sharpness = Math.max(0.0f, Math.min(2.0f, (float) o.optDouble("sharpness", 1.0)));
                entry.grain = clamp01Or((float) o.optDouble("grain", 0.0), 0.0f);
                if (binFile(ctx, id).exists()) {
                    sEntries.add(entry);
                    sLastPreviewVersion = Math.max(sLastPreviewVersion, version);
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void saveMetadataLocked(Context ctx) throws IOException {
        JSONArray arr = new JSONArray();
        try {
            for (LutEntry e : sEntries) {
                JSONObject o = new JSONObject();
                o.put("id", e.id);
                o.put("name", e.name);
                o.put("size", e.size);
                o.put("intensity", e.intensity);
                o.put("version", e.version);
                o.put("createdAt", e.createdAt);
                o.put("accent", e.accentRgb);
                o.put("domMin", toJsonArray(e.domainMin));
                o.put("domMax", toJsonArray(e.domainMax));
                o.put("halation", e.halation);
                o.put("fade", e.fade);
                o.put("vignette", e.vignette);
                o.put("contrast", e.contrast);
                o.put("shadows", e.shadows);
                o.put("highlights", e.highlights);
                o.put("vibrance", e.vibrance);
                o.put("tint", e.tint);
                o.put("warmth", e.warmth);
                o.put("sharpness", e.sharpness);
                o.put("grain", e.grain);
                arr.put(o);
            }
        } catch (JSONException ex) {
            throw new IOException("Could not save custom looks.", ex);
        }
        SharedPreferences prefs = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
        String previous = prefs.getString(KEY_LUTS_JSON, null);
        if (!prefs.edit().putString(KEY_LUTS_JSON, arr.toString()).commit()) {
            // SharedPreferences changes its in-memory copy even if the disk write fails.
            prefs.edit().putString(KEY_LUTS_JSON, previous).apply();
            throw new IOException("Could not save custom looks.");
        }
    }

    private static float[] readFloatArray(JSONArray a, float defVal) {
        float[] r = new float[]{defVal, defVal, defVal};
        if (a != null && a.length() >= 3) {
            for (int i = 0; i < 3; i++) r[i] = (float) a.optDouble(i, defVal);
        }
        return r;
    }

    private static JSONArray toJsonArray(float[] values) {
        JSONArray a = new JSONArray();
        for (float v : values) {
            try {
                a.put((double) v);
            } catch (Throwable ignored) {}
        }
        return a;
    }

    private static void syncAllToNativeLocked(Context ctx) {
        if (sSyncingNative) return;
        sSyncingNative = true;
        try {
            try {
                TomteInitHelper.ensureNativeLoaded();
            } catch (Throwable ignored) {}
            if (sEntries.isEmpty()) {
                sNativeSynced = true;
                return;
            }
            boolean allOk = true;
            for (LutEntry e : sEntries) {
                try {
                    float[] data = readBinaryLut(ctx, e);
                    if (data != null && !pushSlotToNativeSafe(e, data)) {
                        allOk = false;
                    }
                } catch (Throwable ignored) {
                    allOk = false;
                }
            }
            sNativeSynced = allOk;
        } finally {
            sSyncingNative = false;
        }
    }

    private static boolean pushSlotToNativeSafe(LutEntry e, float[] data) {
        try {
            boolean ok = nativeSetUserLut(e.id, e.size, e.domainMin, e.domainMax, e.liveIntensity, data);
            if (ok) {
                try {
                    nativeSetUserLutPolish(e.id, e.halation, e.fade, e.vignette);
                } catch (Throwable ignored) {}
            }
            return ok;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void enqueuePreviewsLocked(Context ctx, LutEntry entry) {
        if (ctx == null) return;
        int id = entry.id;
        long version = entry.version;
        float intensity = entry.intensity;
        float halation = entry.halation;
        float fade = entry.fade;
        float vignette = entry.vignette;
        if (Long.valueOf(version).equals(sPendingPreviews.get(id))) return;
        sPendingPreviews.put(id, version);
        PREVIEW_EXECUTOR.execute(() -> {
            try {
                syncIfContextAvailable();
                for (int scene = 0; scene < SCENE_COUNT; scene++) {
                    synchronized (TomteLutManager.class) {
                        if (!isCurrentPreviewVersionLocked(id, version)) return;
                    }
                    File dst = previewFile(ctx, id, version, scene);
                    if (!dst.exists()) generatePreview(ctx, id, version, intensity, halation, fade, vignette, scene, dst);
                }
            } finally {
                synchronized (TomteLutManager.class) {
                    sPendingPreviews.remove(id, version);
                }
            }
        });
    }

    private static boolean isCurrentPreviewVersionLocked(int id, long version) {
        LutEntry current = findEntryLocked(id);
        return current != null && current.version == version;
    }

    public static Bitmap renderSamplePreviewBitmap(Context ctx, int id, float intensity,
                                                   float halation, float fade, float vignette) {
        if (ctx == null) return null;
        ensureInitialized(ctx);
        Bitmap base = loadBaseSampleBitmap(ctx, 0);
        if (base == null) return null;
        try {
            int w = base.getWidth();
            int h = base.getHeight();
            int[] pixels = new int[w * h];
            base.getPixels(pixels, 0, w, 0, 0, w, h);
            boolean graded;
            try {
                graded = nativeGradePreviewPixelsPolished(id, pixels, w, h, intensity, halation, fade, vignette);
            } catch (Throwable err) {
                graded = nativeGradePreviewPixels(id, pixels, pixels.length, intensity);
            }
            if (!graded) return null;
            Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            out.setPixels(pixels, 0, w, 0, 0, w, h);
            return out;
        } catch (RuntimeException | LinkageError ignored) {
            return null;
        } finally {
            base.recycle();
        }
    }

    private static void generatePreview(Context ctx, int id, long version, float intensity,
                                        float halation, float fade, float vignette,
                                        int scene, File dst) {
        Bitmap base = loadBaseSampleBitmap(ctx, scene);
        if (base == null) return;
        Bitmap out = null;
        File temp = null;
        try {
            int w = base.getWidth();
            int h = base.getHeight();
            int[] pixels = new int[w * h];
            base.getPixels(pixels, 0, w, 0, 0, w, h);
            boolean graded;
            try {
                graded = nativeGradePreviewPixelsPolished(id, pixels, w, h, intensity, halation, fade, vignette);
            } catch (Throwable err) {
                graded = nativeGradePreviewPixels(id, pixels, pixels.length, intensity);
            }
            if (!graded) return;
            out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            out.setPixels(pixels, 0, w, 0, 0, w, h);
            File dir = dst.getParentFile();
            dir.mkdirs();
            temp = File.createTempFile("preview-", ".jpg", dir);
            try (FileOutputStream fos = new FileOutputStream(temp)) {
                if (!out.compress(Bitmap.CompressFormat.JPEG, 88, fos)) return;
            }
            synchronized (TomteLutManager.class) {
                if (isCurrentPreviewVersionLocked(id, version) && temp.renameTo(dst)) {
                    sDirtyForUi = true;
                }
            }
        } catch (IOException | RuntimeException | LinkageError ignored) {
        } finally {
            if (temp != null) temp.delete();
            if (out != null) out.recycle();
            base.recycle();
        }
    }

    public static synchronized void requestSampleThumbnail(Context ctx, LutEntry entry, Consumer<Bitmap> callback) {
        File f = previewFile(ctx, entry.id, entry.version, 0);
        LutEntry current = findEntryLocked(entry.id);
        if (current == null || current.version != entry.version) return;
        if (!f.exists() && sAppContext != null) {
            enqueuePreviewsLocked(sAppContext, current);
        }
        PREVIEW_EXECUTOR.execute(() -> callback.accept(BitmapFactory.decodeFile(f.getAbsolutePath())));
    }

    private static Bitmap loadBaseSampleBitmap(Context ctx, int scene) {
        File baseDir = new File(ctx.getCacheDir(), "user_luts/base");
        if (!baseDir.exists()) baseDir.mkdirs();
        File cached = new File(baseDir, "base_s" + scene + ".jpg");
        if (cached.exists() && cached.length() > 1024) {
            Bitmap bm = BitmapFactory.decodeFile(cached.getAbsolutePath());
            if (bm != null) return bm;
        }
        // All preview jobs share this worker. A failed download can use the offline sample
        // for subsequent LUTs without repeating network timeouts for the same scene.
        if (sBaseDownloadAttempted[scene]) return buildSyntheticSampleBitmap(scene);
        sBaseDownloadAttempted[scene] = true;
        String[] urls = new String[]{
                "https://www.gstatic.com/aiux/gca/sauce/v1/sauce_onboarding_" + scene + "_s0.jpeg",
                "https://www.gstatic.com/aiux/gca/sauce/sauce_onboarding_" + scene + "_s0.jpeg"
        };
        for (String urlStr : urls) {
            byte[] downloaded = tryFetchBytes(urlStr);
            if (downloaded != null && downloaded.length > 1024) {
                Bitmap bm = BitmapFactory.decodeByteArray(downloaded, 0, downloaded.length);
                if (bm != null) {
                    try (FileOutputStream fos = new FileOutputStream(cached)) {
                        fos.write(downloaded);
                    } catch (Throwable ignored) {}
                    return bm;
                }
            }
        }
        return buildSyntheticSampleBitmap(scene);
    }

    private static byte[] tryFetchBytes(String urlStr) {
        HttpURLConnection conn = null;
        try {
            URL url = new URL(urlStr);
            conn = (HttpURLConnection) url.openConnection();
            conn.setConnectTimeout(2500);
            conn.setReadTimeout(3500);
            conn.setInstanceFollowRedirects(true);
            if (conn.getResponseCode() == 200) {
                try (InputStream is = conn.getInputStream();
                     ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                    byte[] buf = new byte[8192];
                    int n;
                    while ((n = is.read(buf)) > 0) baos.write(buf, 0, n);
                    return baos.toByteArray();
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (conn != null) conn.disconnect();
        }
        return null;
    }

    private static Bitmap buildSyntheticSampleBitmap(int scene) {
        final int w = 327;
        final int h = 452;
        int[] px = new int[w * h];
        for (int y = 0; y < h; y++) {
            float ny = (float) y / (h - 1);
            for (int x = 0; x < w; x++) {
                float nx = (float) x / (w - 1);
                float r, g, b;
                switch (scene % 6) {
                    case 0: // Golden hour portrait warmth & teal shadow
                        r = 0.25f + 0.65f * (1.0f - ny * 0.7f) + 0.12f * nx;
                        g = 0.22f + 0.48f * (1.0f - ny * 0.85f) + 0.08f * (1.0f - nx);
                        b = 0.30f + 0.35f * ny + 0.15f * (1.0f - nx);
                        break;
                    case 1: // Vivid landscape sky & foliage
                        if (ny < 0.52f) {
                            r = 0.18f + 0.45f * ny;
                            g = 0.42f + 0.32f * ny;
                            b = 0.88f - 0.15f * ny;
                        } else {
                            r = 0.18f + 0.28f * nx;
                            g = 0.46f + 0.28f * (1.0f - ny);
                            b = 0.16f + 0.10f * nx;
                        }
                        break;
                    case 2: // Sunset neon gradient
                        r = 0.85f - 0.55f * ny + 0.15f * nx;
                        g = 0.25f + 0.35f * (1.0f - Math.abs(ny - 0.45f));
                        b = 0.35f + 0.55f * ny;
                        break;
                    case 3: // Skin-tone & warm tungsten palette
                        r = 0.45f + 0.42f * (1.0f - ny);
                        g = 0.28f + 0.36f * (1.0f - ny) * (0.7f + 0.3f * nx);
                        b = 0.20f + 0.30f * (1.0f - ny) * nx;
                        break;
                    case 4: // Cool coastal blues & sandy neutrals
                        r = 0.12f + 0.68f * (ny * ny);
                        g = 0.36f + 0.44f * ny;
                        b = 0.62f + 0.25f * (1.0f - ny);
                        break;
                    default: // Tonal grayscale + subtle color ramp
                        float l = 0.05f + 0.90f * (1.0f - ny);
                        r = clamp01(l + 0.10f * (nx - 0.5f));
                        g = l;
                        b = clamp01(l - 0.10f * (nx - 0.5f));
                        break;
                }
                int rr = clampByte(Math.round(clamp01(r) * 255.0f));
                int gg = clampByte(Math.round(clamp01(g) * 255.0f));
                int bb = clampByte(Math.round(clamp01(b) * 255.0f));
                px[y * w + x] = 0xFF000000 | (rr << 16) | (gg << 8) | bb;
            }
        }
        Bitmap bm = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        bm.setPixels(px, 0, w, 0, 0, w, h);
        return bm;
    }

    public static Object safeLookMapGet(Map<?, ?> map, Object key, Object originalKey) {
        if (map == null) {
            return null;
        }
        Object existing = map.get(key);
        if (existing != null) {
            return existing;
        }
        if (key == null) {
            return map.get(originalKey);
        }
        synchronized (sFallbackLookMaps) {
            IdentityHashMap<Object, Object> inner = sFallbackLookMaps.get(map);
            if (inner != null) {
                Object cached = inner.get(key);
                if (cached != null) {
                    return cached;
                }
            }
            Object orig = map.get(originalKey);
            if (orig == null) {
                return null;
            }
            Object fresh = orig;
            try {
                java.lang.reflect.Field field = orig.getClass().getField("c");
                Object payload = field.get(orig);
                if (payload instanceof float[]) {
                    float[] arr = ((float[]) payload).clone();
                    LutEntry userEntry = null;
                    try {
                        int lookId = key.getClass().getField("d").getInt(key);
                        if (isUserLutId(lookId)) {
                            synchronized (TomteLutManager.class) {
                                userEntry = findEntryLocked(lookId);
                            }
                        }
                    } catch (Throwable ignored) {}
                    if (userEntry != null) {
                        if (arr.length == 3) {
                            arr[0] = userEntry.contrast;
                            arr[1] = userEntry.shadows;
                            arr[2] = userEntry.highlights;
                        } else if (arr.length == 4) {
                            arr[0] = userEntry.vibrance;
                            arr[1] = userEntry.tint;
                            arr[2] = userEntry.warmth;
                            arr[3] = 0.0f;
                        } else if (arr.length == 2) {
                            arr[0] = userEntry.sharpness;
                            arr[1] = userEntry.grain;
                        }
                    } else if (arr.length == 2) {
                        arr[0] = 1.0f;
                    }
                    payload = arr;
                }
                fresh = orig.getClass().getConstructor(Object.class).newInstance(payload);
            } catch (Throwable ignored) {
            }
            if (inner == null) {
                inner = new IdentityHashMap<>();
                sFallbackLookMaps.put(map, inner);
            }
            inner.put(key, fresh);
            return fresh;
        }
    }

    private static float clamp01(float v) {
        return v < 0.0f ? 0.0f : (v > 1.0f ? 1.0f : v);
    }

    private static final String XMP_DC_LI_START = "<dc:description><rdf:Alt><rdf:li xml:lang=\"x-default\">";
    private static final String XMP_DC_LI_END = "</rdf:li></rdf:Alt></dc:description>";

    public static String escapeXmlText(String value) {
        if (value == null) return "";
        StringBuilder sb = new StringBuilder(value.length());
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            switch (c) {
                case '&': sb.append("&amp;"); break;
                case '<': sb.append("&lt;"); break;
                case '>': sb.append("&gt;"); break;
                case '"': sb.append("&quot;"); break;
                case '\'': sb.append("&apos;"); break;
                default:
                    if (c >= 0x20 || c == '\t' || c == '\n' || c == '\r') sb.append(c);
                    break;
            }
        }
        return sb.toString();
    }

    private static String unescapeXmlText(String value) {
        if (value == null || value.isEmpty()) return value;
        return value.replace("&apos;", "'")
                .replace("&quot;", "\"")
                .replace("&gt;", ">")
                .replace("&lt;", "<")
                .replace("&amp;", "&");
    }

    public static String mergeLookDescriptionIntoXmp(String existingXmp, String lookTag) {
        if (lookTag == null || lookTag.isEmpty()) return existingXmp;
        String descBlock = "<rdf:Description rdf:about=\"\" xmlns:dc=\"http://purl.org/dc/elements/1.1/\">"
                + XMP_DC_LI_START + escapeXmlText(lookTag) + XMP_DC_LI_END
                + "</rdf:Description>";
        if (existingXmp == null || existingXmp.trim().isEmpty()) {
            return "<x:xmpmeta xmlns:x=\"adobe:ns:meta/\">"
                    + "<rdf:RDF xmlns:rdf=\"http://www.w3.org/1999/02/22-rdf-syntax-ns#\">"
                    + descBlock
                    + "</rdf:RDF></x:xmpmeta>";
        }
        if (existingXmp.contains("dc:description")) return existingXmp;
        int idx = existingXmp.lastIndexOf("</rdf:RDF>");
        if (idx >= 0) {
            return existingXmp.substring(0, idx) + descBlock + existingXmp.substring(idx);
        }
        return existingXmp;
    }

    public static String extractLookDescriptionFromXmp(String xmp) {
        if (xmp == null || xmp.isEmpty()) return null;
        int start = xmp.indexOf(XMP_DC_LI_START);
        if (start < 0) return null;
        start += XMP_DC_LI_START.length();
        int end = xmp.indexOf(XMP_DC_LI_END, start);
        if (end <= start) return null;
        String extracted = unescapeXmlText(xmp.substring(start, end));
        return extracted.startsWith("Look: ") ? extracted : null;
    }
}

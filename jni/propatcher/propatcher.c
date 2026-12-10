#include <jni.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
#include <sys/mman.h>
#include <unistd.h>
#include <link.h>
#include <dlfcn.h>
#include <errno.h>
#include <pthread.h>
#include <time.h>
#include <android/log.h>
#include <android/hardware_buffer.h>
#include <android/hardware_buffer_jni.h>
#include <arm_neon.h>
#include <EGL/egl.h>
#include <EGL/eglext.h>
#include <GLES3/gl3.h>
#include <GLES2/gl2ext.h>
#include "user_lut_core.h"

#ifndef EGL_OPENGL_ES3_BIT_KHR
#define EGL_OPENGL_ES3_BIT_KHR 0x00000040
#endif

#define LOG_TAG "ProPatcher"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

JNIEXPORT jboolean JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeIsProPatcherLoaded(JNIEnv *env, jclass clazz) {
    (void)env; (void)clazz;
    return JNI_TRUE;
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeApplyTuning(
    JNIEnv *env, jclass clazz, jfloat sharpenScale, jint denoiseMode) {
    (void)env; (void)clazz; (void)sharpenScale; (void)denoiseMode;
    // Bypassed: Tuning is applied via real-time NEON SIMD algorithms on HardwareBuffers
    // and InterleavedWriteViewU8 frames (nativeSetFineTuning).
    // Direct .rodata/text segment mprotect is strictly bypassed to guarantee stability
    // and full compatibility on GrapheneOS (W^X security policies) and Pixel 10.
    LOGI("nativeApplyTuning: bypassed for GOS and Pixel 10 memory safety");
}

static inline uint8_t clamp_u8(int v) {
    if (v < 0) return 0;
    if (v > 255) return 255;
    return (uint8_t)v;
}

// ---------------------------------------------------------------------------
// Photographic Tone Curve & Chroma Calibration Engine (Google Tomte Aligned)
// ---------------------------------------------------------------------------

typedef struct {
    float contrast_p;    // Sigmoid exponent (>1.0 = punchy S-curve, <1.0 = soft/log)
    float black_lift;    // Black pedestal in [0.0, 1.0] (lifted film blacks)
    float white_comp;    // White shoulder point in [0.0, 1.0] (highlight roll-off)
    float saturation;    // Chroma saturation factor (0.0 = monochrome, >1.0 = punch)
    float shift_u;       // Blue/Yellow tint (- = yellow/warm, + = blue/cool)
    float shift_v;       // Red/Green tint (+ = red/amber/magenta, - = olive/cyan)
    int is_monochrome;   // 1 for Black Tie (zero chroma)
    float highlight_lift; // Upper-half tone lift in [0.0, 1.0], tapering to white
} LookProfile;

// Base grades for the 13 Look IDs. Keep Natural gentle and give the stylized
// presets distinct combinations of shadow depth, saturation and tint.
static const LookProfile s_look_profiles[13] = {
    { 1.00f, 0.0f, 1.0f, 1.00f, 0.0f, 0.0f, 0, 0.0f },                       // 0: Original
    { 0.96f, 3.0f/255.0f, 253.0f/255.0f, 0.94f, 0.0f, 0.0f, 0, 0.0f },       // 1: Natural
    { 0.91f, 12.0f/255.0f, 249.0f/255.0f, 0.56f, +2.0f, -1.0f, 0, 0.0f },    // 2: Minimal
    { 1.38f, 0.0f, 253.0f/255.0f, 0.96f, +6.0f, -3.5f, 0, 0.0f },            // 3: Shadows
    { 0.91f, 8.0f/255.0f, 251.0f/255.0f, 1.06f, -9.0f, +5.0f, 0, 0.0f },     // 4: Vanilla
    { 1.27f, 0.0f, 254.0f/255.0f, 1.31f, +7.0f, -4.0f, 0, 0.89f },           // 5: Digi
    { 1.38f, 0.0f, 1.0f, 0.00f, 0.0f, 0.0f, 1, 0.0f },                       // 6: Black Tie
    { 0.90f, 18.0f/255.0f, 241.0f/255.0f, 0.91f, -10.0f, -6.0f, 0, 0.0f },   // 7: Dijon
    { 1.31f, 3.0f/255.0f, 250.0f/255.0f, 1.13f, -7.0f, +7.0f, 0, 0.0f },     // 8: Buffalo
    { 0.81f, 25.0f/255.0f, 232.0f/255.0f, 0.65f, 0.0f, 0.0f, 0, 0.0f },      // 9: Flat
    { 1.08f, 10.0f/255.0f, 247.0f/255.0f, 0.96f, -5.0f, +5.0f, 0, 0.41f },   // 10: Classic
    { 1.23f, 0.0f, 254.0f/255.0f, 1.11f, +3.0f, +6.0f, 0, 0.68f },           // 11: Editorial
    { 1.20f, 1.0f/255.0f, 252.0f/255.0f, 1.39f, -2.0f, +5.0f, 0, 0.55f }     // 12: Velvet
};

// Google Camera 11.1.040.982810059.19 Tomte tone tables, sampled at
// display luma 0, 16, ..., 240, 255. Convert the native linear tables to
// display luma and align each one's black, middle gray, and white to the
// current preset. The source offsets in libgcastartup.so are noted below.
static const uint8_t* const s_stock_look_tones[13] = {
    [5] = (const uint8_t[17]){
          0,  5, 12, 20, 31, 50, 73, 98, 128, 153, 175, 193, 209, 222, 234, 245, 254
    }, // Digi, 0x7f3474
    [10] = (const uint8_t[17]){
         10, 12, 16, 26, 42, 63, 85, 108, 129, 149, 168, 183, 198, 212, 224, 234, 247
    }, // Classic, 0x7eb474
    [11] = (const uint8_t[17]){
          0,  4,  8, 11, 24, 45, 70, 99, 128, 152, 175, 195, 214, 231, 242, 246, 254
    }, // Editorial, 0x7ff474
    [12] = (const uint8_t[17]){
          1,  2,  5, 12, 28, 50, 74, 100, 127, 154, 180, 205, 226, 243, 249, 250, 252
    }, // Velvet, 0x80f474
};

static uint8_t s_lut_y[13][256];
static uint8_t s_lut_u[13][256];
static uint8_t s_lut_v[13][256];
static int s_luts_initialized = 0;

static void init_look_luts(void) {
    if (s_luts_initialized) return;

    for (int id = 0; id < 13; id++) {
        const LookProfile* p = &s_look_profiles[id];
        const uint8_t* stock_tone = s_stock_look_tones[id];
        
        // 1. Build Y (Luma) Tone Curve with continuous smooth sigmoid
        for (int i = 0; i < 256; i++) {
            if (id == 0) {
                s_lut_y[id][i] = (uint8_t)i;
                continue;
            }
            float x = (float)i / 255.0f;
            if (p->highlight_lift > 0.0f && x > 0.5f) {
                // Lift bright tones smoothly and keep the black, midpoint and white anchors.
                float t = 2.0f * x - 1.0f;
                x += 0.5f * p->highlight_lift * t * t * (1.0f - t);
            }
            float sig;
            if (x <= 0.0001f) {
                sig = 0.0f;
            } else if (x >= 0.9999f) {
                sig = 1.0f;
            } else {
                float xp = powf(x, p->contrast_p);
                float omxp = powf(1.0f - x, p->contrast_p);
                sig = xp / (xp + omxp);
            }
            float y_out = p->black_lift + sig * (p->white_comp - p->black_lift);
            float luma = y_out * 255.0f;
            if (stock_tone) {
                int segment = i / 16;
                float width = segment == 15 ? 15.0f : 16.0f;
                float position = (i - segment * 16) / width;
                float stock_luma = stock_tone[segment] +
                        position * (stock_tone[segment + 1] - stock_tone[segment]);
                // Ease toward the stock curve for an already tone-mapped image.
                luma += 0.16f * (stock_luma - luma);
            }
            int val = (int)roundf(luma);
            s_lut_y[id][i] = clamp_u8(val);
        }

        // 2. Build U and V (Chroma) LUTs with parabolic tapering for highlights and deep shadows
        for (int i = 0; i < 256; i++) {
            if (id == 0) {
                s_lut_u[id][i] = (uint8_t)i;
                s_lut_v[id][i] = (uint8_t)i;
                continue;
            }
            if (p->is_monochrome) {
                s_lut_u[id][i] = 128;
                s_lut_v[id][i] = 128;
            } else {
                float d = (float)(i - 128);
                float d_sat = d * p->saturation;
                float norm_d = fabsf(d) / 128.0f;
                if (norm_d > 1.0f) norm_d = 1.0f;
                float w = 1.0f - norm_d * norm_d; // 1.0 at neutral, 0.0 at saturated extremes
                if (w < 0.0f) w = 0.0f;

                int u_val = (int)roundf(128.0f + d_sat + p->shift_u * w);
                int v_val = (int)roundf(128.0f + d_sat + p->shift_v * w);
                s_lut_u[id][i] = clamp_u8(u_val);
                s_lut_v[id][i] = clamp_u8(v_val);
            }
        }
    }
    s_luts_initialized = 1;
    LOGI("ProPatcher: 13-Look Calibrated Photographic LUTs initialized.");
}

typedef struct {
    float contrast;
    float shadows;
    float highlights;
    float vibrance;
    float tint;
    float warmth;
    float sharpness;
} GradeTuning;

static GradeTuning s_viewfinder_tuning = { .sharpness = 1.0f };

static GradeTuning capture_grade_tuning(JNIEnv* env, jfloatArray snapshot) {
    GradeTuning tuning = s_viewfinder_tuning;
    // The snapshot starts with the Look ID, followed by the seven grade controls.
    if (snapshot && (*env)->GetArrayLength(env, snapshot) >= 8) {
        float values[7];
        (*env)->GetFloatArrayRegion(env, snapshot, 1, 7, values);
        tuning = (GradeTuning){
            values[0], values[1], values[2], values[3], values[4], values[5], values[6]
        };
    }
    return tuning;
}

static int capture_is_p3(JNIEnv* env, jfloatArray snapshot) {
    if (snapshot && (*env)->GetArrayLength(env, snapshot) >= 17) {
        float flag = 0.0f;
        (*env)->GetFloatArrayRegion(env, snapshot, 16, 1, &flag);
        return flag > 0.5f ? 1 : 0;
    }
    return 0;
}

static pthread_mutex_t s_grade_lock = PTHREAD_MUTEX_INITIALIZER;

static uint8_t s_active_lut_y[256];
static uint8_t s_active_lut_u[256];
static uint8_t s_active_lut_v[256];
static uint8_t s_tint_weight[256];
static uint8_t s_sat_weight[256];
static uint8_t s_luma_roll_off[256];
static int s_roll_off_active = 0;

static inline int is_native_bypassed_look(int lookId) {
    // Looks 2, 5..12 bypass libgcastartup.so's broken Pixel-10 TomteGlobalTonemap
    // LUTs/CLUTs (TomteMetadata.type = 0), so propatcher applies their calibrated
    // base tone curve cleanly in a single pass. Default Looks {0, 1, 3, 4} keep
    // their native Gcam HDR+ path + highlight roll-off unchanged.
    return (lookId == 2 || (lookId >= 5 && lookId <= 12));
}
static float s_active_saturation = 1.0f;
static float s_active_shift_u = 0.0f;
static float s_active_shift_v = 0.0f;
static int s_active_look_id = -999;
static GradeTuning s_last_tuning;
static int s_active_lut_valid = 0;

static float tone_zone_weight(float position) {
    float arch = 4.0f * position * (1.0f - position);
    return arch * arch;
}

static void update_active_luts(int lookId, GradeTuning tuning) {
    if (s_active_lut_valid && s_active_look_id == lookId &&
        memcmp(&s_last_tuning, &tuning, sizeof(tuning)) == 0) {
        return;
    }

    const LookProfile* base_p = (lookId >= 0 && lookId < 13) ? &s_look_profiles[lookId] : &s_look_profiles[0];

    // Apply the sliders to the existing grade in output luminance space.
    // The contrast pivot and both endpoints stay fixed. Shadows and highlights
    // taper to zero on their own side of the midpoint.
    const float contrast = fminf(1.0f, fmaxf(-1.0f, tuning.contrast));
    const float shadow_amount = 0.075f * fminf(1.0f, fmaxf(-1.0f, tuning.shadows));
    const float highlight_amount = 0.075f * fminf(1.0f, fmaxf(-1.0f, tuning.highlights));
    for (int i = 0; i < 256; i++) {
        float y_base = s_lut_y[lookId][i] / 255.0f;
        float contrast_delta = contrast * y_base * (1.0f - y_base) * (y_base - 0.5f);
        float zone_delta = y_base < 0.5f
                ? shadow_amount * tone_zone_weight(y_base * 2.0f)
                : highlight_amount * tone_zone_weight((y_base - 0.5f) * 2.0f);
        float y_out = y_base + contrast_delta + zone_delta;
        uint8_t mapped = clamp_u8((int)roundf(y_out * 255.0f));
        s_active_lut_y[i] = mapped;
    }

    // Build Luminance-Weighted Split-Toning weights:
    // Pure shadows (< 24): ramp from 0 to 255 (keeps blacks deep and ink-rich)
    // Midtones (24..205): 255 (full rich photographic tone)
    // Highlights (> 205): ramp down from 255 to 0 (specular whites stay clean)
    for (int i = 0; i < 256; i++) {
        int w = 255;
        if (i < 24) {
            w = (i * 255) / 24;
        } else if (i > 205) {
            w = ((255 - i) * 255) / 50;
        }
        if (w < 0) w = 0;
        if (w > 255) w = 255;
        s_tint_weight[i] = (uint8_t)w;
    }

    // Filmic Highlight Desaturation Roll-off weights:
    // For native-bypassed Looks (2, 5..12): taper chroma boost smoothly from Y > 175
    // down to 0 at 255 so saturated sky/skin highlights never single-channel clip.
    // For Default Looks (0, 1, 3, 4): preserve existing Y > 215 roll-off threshold.
    const int bypassed = is_native_bypassed_look(lookId);
    for (int i = 0; i < 256; i++) {
        int sw = 255;
        if (bypassed) {
            if (i > 175) {
                float hw = (float)(255 - i) / 80.0f;
                if (hw < 0.0f) hw = 0.0f;
                sw = (int)roundf(255.0f * hw * hw);
            }
        } else if (i > 215) {
            sw = ((255 - i) * 255) / 40;
        }
        if (sw < 0) sw = 0;
        if (sw > 255) sw = 255;
        s_sat_weight[i] = (uint8_t)sw;
    }

    // 4. Vibrance (Saturation)
    float eff_saturation = base_p->saturation;
    if (!base_p->is_monochrome) {
        eff_saturation *= (1.0f + 0.70f * tuning.vibrance);
        if (eff_saturation < 0.0f) eff_saturation = 0.0f;
        if (eff_saturation > 2.50f) eff_saturation = 2.50f;
    }

    // 5. Warmth & Tint (Temperature / tint shift)
    // Warmth shifts along Yellow-Amber / Blue axis: +Warmth decreases U (-24), increases V (+12)
    // Tint shifts along Magenta / Green axis: +Tint decreases U (-15) and increases V (+20)
    float eff_shift_u = base_p->shift_u - (tuning.warmth * 24.0f) - (tuning.tint * 15.0f);
    float eff_shift_v = base_p->shift_v + (tuning.warmth * 12.0f) + (tuning.tint * 20.0f);

    s_active_saturation = eff_saturation;
    s_active_shift_u = eff_shift_u;
    s_active_shift_v = eff_shift_v;

    // Build U and V (Chroma) LUTs
    for (int i = 0; i < 256; i++) {
        if (base_p->is_monochrome) {
            s_active_lut_u[i] = 128;
            s_active_lut_v[i] = 128;
        } else {
            float d = (float)(i - 128);
            float d_sat = d * eff_saturation;
            float norm_d = fabsf(d) / 128.0f;
            if (norm_d > 1.0f) norm_d = 1.0f;
            float w = 1.0f - norm_d * norm_d;
            if (w < 0.0f) w = 0.0f;

            int u_val = (int)roundf(128.0f + d_sat + eff_shift_u * w);
            int v_val = (int)roundf(128.0f + d_sat + eff_shift_v * w);
            s_active_lut_u[i] = clamp_u8(u_val);
            s_active_lut_v[i] = clamp_u8(v_val);
        }
    }

    // Original and software Looks use the same tone curve in preview and capture.
    // Native Looks receive their slider values through Gcam's tone metadata.
    if (bypassed || lookId == 0) {
        s_roll_off_active = bypassed || tuning.contrast != 0.0f || tuning.shadows != 0.0f || tuning.highlights != 0.0f;
        memcpy(s_luma_roll_off, s_active_lut_y, sizeof(s_luma_roll_off));
    } else {
        s_roll_off_active = 1;

        for (int i = 0; i < 256; i++) {
            if (i <= 120) {
                s_luma_roll_off[i] = (uint8_t)i;
            } else if (i == 255) {
                s_luma_roll_off[i] = 255;
            } else {
                float t = (float)(i - 120) / 135.0f;
                float curve = sinf(3.14159265f * powf(t, 0.75f));
                float pull = 18.0f * curve;
                int val = (int)roundf((float)i - pull);
                s_luma_roll_off[i] = clamp_u8(val);
            }
        }
    }

    s_active_look_id = lookId;
    s_last_tuning = tuning;
    s_active_lut_valid = 1;
}

static UserLutSlot s_user_luts[MAX_USER_LUTS];
static uint32_t s_user_lut_gen_counter = 1;

static inline int has_active_grade_tuning(GradeTuning tuning) {
    return (fabsf(tuning.contrast) > 0.01f ||
            fabsf(tuning.shadows) > 0.01f ||
            fabsf(tuning.highlights) > 0.01f ||
            fabsf(tuning.vibrance) > 0.01f ||
            fabsf(tuning.tint) > 0.01f ||
            fabsf(tuning.warmth) > 0.01f ||
            fabsf(tuning.sharpness - 1.0f) > 0.02f);
}

static int clone_user_lut_cpu(int look_id, UserLutSlot* dst) {
    if (!is_user_lut_id(look_id)) return 0;
    const UserLutSlot* src = &s_user_luts[look_id - USER_LUT_BASE_ID];
    if (!src->valid || !src->q15_rgb || src->size < USER_LUT_MIN_SIZE || src->size > USER_LUT_MAX_SIZE) {
        return 0;
    }
    const size_t n = (size_t)src->size;
    const size_t bytes = n * n * n * 3 * sizeof(uint16_t);
    uint16_t* copy = (uint16_t*)malloc(bytes);
    if (!copy) return 0;
    memcpy(copy, src->q15_rgb, bytes);
    *dst = *src;
    dst->q15_rgb = copy;
    dst->atlas_rgba = NULL;
    dst->cube_rgba_f16 = NULL;
    return 1;
}

/* Precomputed sRGB EOTF [0..255] and fast inverse OETF table [0..4096]. */
static float s_srgb_to_lin_tab[256];
static float s_lin_to_srgb_tab[4097];
static pthread_once_t s_srgb_tab_once = PTHREAD_ONCE_INIT;

static void init_srgb_transfer_tables(void) {
    for (int i = 0; i < 256; i++) {
        float c = (float)i * (1.0f / 255.0f);
        s_srgb_to_lin_tab[i] = (c <= 0.04045f)
            ? (c * (1.0f / 12.92f))
            : powf((c + 0.055f) * (1.0f / 1.055f), 2.4f);
    }
    for (int i = 0; i <= 4096; i++) {
        float c = (float)i * (1.0f / 4096.0f);
        s_lin_to_srgb_tab[i] = (c <= 0.0031308f)
            ? (c * 12.92f)
            : (1.055f * powf(c, 1.0f / 2.4f) - 0.055f);
    }
}

static inline float fast_srgb_to_lin_f(float c) {
    if (c <= 0.0f) return 0.0f;
    if (c <= 0.04045f) return c * (1.0f / 12.92f);
    if (c <= 1.0f) return powf((c + 0.055f) * (1.0f / 1.055f), 2.4f);
    return powf((c + 0.055f) * (1.0f / 1.055f), 2.4f);
}

static inline float fast_lin_to_srgb_f(float c) {
    if (c <= 0.0f) return 0.0f;
    if (c >= 1.0f) {
        return 1.055f * powf(c, 1.0f / 2.4f) - 0.055f;
    }
    float scaled = c * 4096.0f;
    int idx = (int)scaled;
    if (idx >= 4096) return s_lin_to_srgb_tab[4096];
    float frac = scaled - (float)idx;
    return s_lin_to_srgb_tab[idx] + (s_lin_to_srgb_tab[idx + 1] - s_lin_to_srgb_tab[idx]) * frac;
}

typedef struct {
    const UserLutSlot* slot;
    uint8_t* data;
    uint32_t width;
    uint32_t height;
    uint32_t y_start;
    uint32_t y_end;
    uint32_t channels;
    uint32_t stride;
    float intensity;
    float wb_r;
    float wb_g;
    float wb_b;
    float shadows;
    float highlights;
    float contrast;
    float vibrance;
    float halation;
    float fade;
    float vignette;
    const float* halo_map;
    uint32_t halo_w;
    uint32_t halo_h;
    uint32_t halo_ds;
    int has_wb;
    int is_p3;
} UserLutColorArgs;

static float* build_halation_glow_map(const uint8_t* data,
                                      uint32_t width,
                                      uint32_t height,
                                      uint32_t channels,
                                      uint32_t stride,
                                      uint32_t* out_w,
                                      uint32_t* out_h,
                                      uint32_t* out_ds) {
    uint32_t min_dim = width < height ? width : height;
    uint32_t ds = min_dim / 180u;
    if (ds < 2u) ds = 2u;
    if (ds > 16u) ds = 16u;
    uint32_t gw = (width + ds - 1u) / ds;
    uint32_t gh = (height + ds - 1u) / ds;
    if (gw < 2u || gh < 2u) return NULL;
    float* map = (float*)calloc((size_t)gw * gh, sizeof(float));
    float* tmp = (float*)calloc((size_t)gw * gh, sizeof(float));
    if (!map || !tmp) {
        free(map);
        free(tmp);
        return NULL;
    }

    for (uint32_t gy = 0; gy < gh; gy++) {
        uint32_t y0 = gy * ds;
        uint32_t y1 = y0 + ds / 2u;
        if (y0 >= height) y0 = height - 1u;
        if (y1 >= height) y1 = height - 1u;
        for (uint32_t gx = 0; gx < gw; gx++) {
            uint32_t x0 = gx * ds;
            uint32_t x1 = x0 + ds / 2u;
            if (x0 >= width) x0 = width - 1u;
            if (x1 >= width) x1 = width - 1u;
            uint32_t xs[2] = {x0, x1};
            uint32_t ys[2] = {y0, y1};
            float sum = 0.0f;
            for (int sy = 0; sy < 2; sy++) {
                const uint8_t* row = data + (size_t)ys[sy] * stride;
                for (int sx = 0; sx < 2; sx++) {
                    const uint8_t* p = row + (size_t)xs[sx] * channels;
                    float pr = (float)p[0] * (1.0f / 255.0f);
                    float pg = (float)p[1] * (1.0f / 255.0f);
                    float pb = (float)p[2] * (1.0f / 255.0f);
                    float lum = 0.2126f * pr + 0.7152f * pg + 0.0722f * pb;
                    float peak = pr > pg ? (pr > pb ? pr : pb) : (pg > pb ? pg : pb);
                    float energy = lum + (peak - lum) * 0.35f;
                    if (energy > 0.42f) {
                        float t = (energy - 0.42f) * (1.0f / 0.54f);
                        if (t > 1.0f) t = 1.0f;
                        sum += t * t * (1.85f - 0.85f * t);
                    }
                }
            }
            map[(size_t)gy * gw + gx] = sum * 0.25f;
        }
    }

    static const float k[5] = {1.0f / 16.0f, 4.0f / 16.0f, 6.0f / 16.0f, 4.0f / 16.0f, 1.0f / 16.0f};
    for (int pass = 0; pass < 2; pass++) {
        for (uint32_t gy = 0; gy < gh; gy++) {
            for (uint32_t gx = 0; gx < gw; gx++) {
                float acc = 0.0f;
                for (int d = -2; d <= 2; d++) {
                    int sx = (int)gx + d;
                    if (sx < 0) sx = 0;
                    if (sx >= (int)gw) sx = (int)gw - 1;
                    acc += map[(size_t)gy * gw + (uint32_t)sx] * k[d + 2];
                }
                tmp[(size_t)gy * gw + gx] = acc;
            }
        }
        for (uint32_t gy = 0; gy < gh; gy++) {
            for (uint32_t gx = 0; gx < gw; gx++) {
                float acc = 0.0f;
                for (int d = -2; d <= 2; d++) {
                    int sy = (int)gy + d;
                    if (sy < 0) sy = 0;
                    if (sy >= (int)gh) sy = (int)gh - 1;
                    acc += tmp[(size_t)sy * gw + gx] * k[d + 2];
                }
                map[(size_t)gy * gw + gx] = acc;
            }
        }
    }

    free(tmp);
    *out_w = gw;
    *out_h = gh;
    *out_ds = ds;
    return map;
}

static inline float sample_halation_glow(const UserLutColorArgs* args, uint32_t x, uint32_t y) {
    float fx = ((float)x + 0.5f) / (float)args->halo_ds - 0.5f;
    float fy = ((float)y + 0.5f) / (float)args->halo_ds - 0.5f;
    if (fx < 0.0f) fx = 0.0f;
    if (fy < 0.0f) fy = 0.0f;
    int x0 = (int)fx;
    int y0 = (int)fy;
    int max_x = (int)args->halo_w - 1;
    int max_y = (int)args->halo_h - 1;
    if (x0 > max_x) x0 = max_x;
    if (y0 > max_y) y0 = max_y;
    int x1 = x0 < max_x ? x0 + 1 : max_x;
    int y1 = y0 < max_y ? y0 + 1 : max_y;
    float wx = fx - (float)x0;
    float wy = fy - (float)y0;
    const float* m = args->halo_map;
    uint32_t gw = args->halo_w;
    float c00 = m[(size_t)y0 * gw + (uint32_t)x0];
    float c10 = m[(size_t)y0 * gw + (uint32_t)x1];
    float c01 = m[(size_t)y1 * gw + (uint32_t)x0];
    float c11 = m[(size_t)y1 * gw + (uint32_t)x1];
    float top = c00 + (c10 - c00) * wx;
    float bot = c01 + (c11 - c01) * wx;
    return top + (bot - top) * wy;
}

static inline void compute_prelut_wb_gains(float warmth, float tint, float* rg, float* gg, float* bg) {
    float r = 1.0f + 0.18f * warmth + 0.08f * tint;
    float g = 1.0f - 0.11f * tint;
    float b = 1.0f - 0.18f * warmth + 0.08f * tint;
    if (r < 0.25f) r = 0.25f;
    if (g < 0.25f) g = 0.25f;
    if (b < 0.25f) b = 0.25f;
    float norm = 0.2126f * r + 0.7152f * g + 0.0722f * b;
    float inv_norm = (norm > 1e-4f) ? (1.0f / norm) : 1.0f;
    *rg = r * inv_norm;
    *gg = g * inv_norm;
    *bg = b * inv_norm;
}

static void user_lut_grade_color_rows(const UserLutColorArgs* args) {
    const UserLutSlot* slot = args->slot;
    const float intensity = args->intensity;
    const float wb_r = args->wb_r;
    const float wb_g = args->wb_g;
    const float wb_b = args->wb_b;
    const float shadows = args->shadows;
    const float highlights = args->highlights;
    const float contrast = args->contrast;
    const float vibrance = args->vibrance;
    const int has_wb = args->has_wb;
    const int is_p3 = args->is_p3;
    const int has_tone = (fabsf(shadows) > 0.005f || fabsf(highlights) > 0.005f || intensity > 0.001f);
    const int has_contrast = (fabsf(contrast) > 0.005f);
    const int has_vibrance = (fabsf(vibrance) > 0.005f);
    const float halation = args->halation;
    const float fade = args->fade;
    const float vignette = args->vignette;
    const int has_halo = (halation > 0.001f && args->halo_map != NULL);
    const int has_fade = (fade > 0.001f);
    const int has_vig = (vignette > 0.001f);
    const float max_dim = (float)(args->width > args->height ? args->width : args->height);
    const float sx_norm = (float)args->width / fmaxf(max_dim, 1.0f);
    const float sy_norm = (float)args->height / fmaxf(max_dim, 1.0f);
    const float inv_w = 1.0f / fmaxf((float)args->width, 1.0f);
    const float inv_h = 1.0f / fmaxf((float)args->height, 1.0f);

    for (uint32_t y = args->y_start; y < args->y_end; y++) {
        uint8_t* px = args->data + (size_t)y * args->stride;
        const float ny = (((float)y + 0.5f) * inv_h - 0.5f) * sy_norm;
        for (uint32_t x = 0; x < args->width; x++) {
            float r, g, b;
            float res_r = 0.0f, res_g = 0.0f, res_b = 0.0f;

            if (is_p3) {
                float lr = s_srgb_to_lin_tab[px[0]];
                float lg = s_srgb_to_lin_tab[px[1]];
                float lb = s_srgb_to_lin_tab[px[2]];
                float sr = 1.2249401f * lr - 0.2249402f * lg;
                float sg = -0.0420569f * lr + 1.0420569f * lg;
                float sb = -0.0196376f * lr - 0.0786361f * lg + 1.0982736f * lb;
                float cr = clamp01_f(sr);
                float cg = clamp01_f(sg);
                float cb = clamp01_f(sb);
                res_r = sr - cr;
                res_g = sg - cg;
                res_b = sb - cb;
                r = fast_lin_to_srgb_f(cr);
                g = fast_lin_to_srgb_f(cg);
                b = fast_lin_to_srgb_f(cb);
            } else {
                r = (float)px[0] * (1.0f / 255.0f);
                g = (float)px[1] * (1.0f / 255.0f);
                b = (float)px[2] * (1.0f / 255.0f);
            }

            /* Pre-LUT White Balance (scene-referred linear light before film curve) */
            if (has_wb) {
                float lr = fast_srgb_to_lin_f(r) * wb_r;
                float lg = fast_srgb_to_lin_f(g) * wb_g;
                float lb = fast_srgb_to_lin_f(b) * wb_b;
                float max_c = fmaxf(lr, fmaxf(lg, lb));
                if (max_c > 1.0f) {
                    float lum = 0.2126f * lr + 0.7152f * lg + 0.0722f * lb;
                    if (lum >= 1.0f) {
                        float scale = 1.0f / max_c;
                        lr *= scale; lg *= scale; lb *= scale;
                    } else {
                        float scale = (1.0f - lum) / fmaxf(max_c - lum, 1e-5f);
                        lr = lum + (lr - lum) * scale;
                        lg = lum + (lg - lum) * scale;
                        lb = lum + (lb - lum) * scale;
                    }
                }
                r = fast_lin_to_srgb_f(lr);
                g = fast_lin_to_srgb_f(lg);
                b = fast_lin_to_srgb_f(lb);
            }

            /* Pre-LUT Shadows / Highlights + gentle filmic highlight shoulder into LUT */
            if (has_tone) {
                float lum = 0.2126f * r + 0.7152f * g + 0.0722f * b;
                float zone_delta = 0.0f;
                if (lum < 0.5f) {
                    zone_delta = 0.15f * shadows * tone_zone_weight(lum * 2.0f);
                } else {
                    zone_delta = (0.16f * highlights - 0.045f * intensity) * tone_zone_weight((lum - 0.5f) * 2.0f);
                }
                float y_new = clamp01_f(lum + zone_delta);
                float ratio = y_new / fmaxf(lum, 1e-4f);
                float d = y_new - lum;
                r = clamp01_f(r * (0.35f + 0.65f * ratio) + d * 0.35f);
                g = clamp01_f(g * (0.35f + 0.65f * ratio) + d * 0.35f);
                b = clamp01_f(b * (0.35f + 0.65f * ratio) + d * 0.35f);
            }

            /* Tetrahedral 3D LUT evaluation + intensity blend */
            float out_r = r, out_g = g, out_b = b;
            if (intensity > 0.001f) {
                float lut_r, lut_g, lut_b;
                user_lut_eval_tetra_f32(slot, r, g, b, &lut_r, &lut_g, &lut_b);
                out_r = r + (lut_r - r) * intensity;
                out_g = g + (lut_g - g) * intensity;
                out_b = b + (lut_b - b) * intensity;
            }

            /* Post-LUT Contrast & Vibrance */
            if (has_contrast || has_vibrance) {
                float lum_g = 0.2126f * out_r + 0.7152f * out_g + 0.0722f * out_b;
                float y_c = lum_g;
                if (has_contrast) {
                    y_c = clamp01_f(lum_g + 1.15f * contrast * lum_g * (1.0f - lum_g) * (lum_g - 0.5f));
                }
                float sat = 1.0f;
                if (has_vibrance) {
                    float sw = 1.0f;
                    if (y_c > 0.72f) {
                        float hw = clamp01_f((1.0f - y_c) * (1.0f / 0.28f));
                        sw = hw * hw;
                    }
                    sat = (vibrance >= 0.0f) ? (1.0f + 0.65f * vibrance * sw) : (1.0f + 0.65f * vibrance);
                }
                out_r = clamp01_f(y_c + (out_r - lum_g) * sat);
                out_g = clamp01_f(y_c + (out_g - lum_g) * sat);
                out_b = clamp01_f(y_c + (out_b - lum_g) * sat);
            }

            /* Creative Look Polish: warm halation bloom, optical vignette, matte fade */
            if (has_halo) {
                float hg = sample_halation_glow(args, x, y) * halation * 0.52f;
                float hr = hg;
                float hgr = hg * 0.56f;
                float hb = hg * 0.22f;
                out_r = clamp01_f(out_r + hr * (1.0f - 0.65f * out_r));
                out_g = clamp01_f(out_g + hgr * (1.0f - 0.65f * out_g));
                out_b = clamp01_f(out_b + hb * (1.0f - 0.65f * out_b));
            }
            if (has_vig) {
                float nx = (((float)x + 0.5f) * inv_w - 0.5f) * sx_norm;
                float dist = sqrtf(nx * nx + ny * ny);
                float t = clamp01_f((dist - 0.18f) * (1.0f / 0.46f));
                float ss = t * t * (3.0f - 2.0f * t);
                float vig = 1.0f - vignette * 0.44f * ss;
                out_r *= vig;
                out_g *= vig;
                out_b *= vig;
            }
            if (has_fade) {
                float lift = fade * 0.075f;
                out_r = lift + out_r * (1.0f - lift);
                out_g = lift + out_g * (1.0f - lift);
                out_b = lift + out_b * (1.0f - lift);
            }

            /* Convert back to Display P3 if input came from P3 pipeline */
            if (is_p3) {
                float lr = fast_srgb_to_lin_f(out_r) + res_r * 0.65f;
                float lg = fast_srgb_to_lin_f(out_g) + res_g * 0.65f;
                float lb = fast_srgb_to_lin_f(out_b) + res_b * 0.65f;
                float pr = clamp01_f(0.8224621f * lr + 0.1775380f * lg);
                float pg = clamp01_f(0.0331942f * lr + 0.9668058f * lg);
                float pb = clamp01_f(0.0170826f * lr + 0.0723974f * lg + 0.9105200f * lb);
                out_r = fast_lin_to_srgb_f(pr);
                out_g = fast_lin_to_srgb_f(pg);
                out_b = fast_lin_to_srgb_f(pb);
            }

            /* 4x4 ordered Bayer dithering on quantization to 8-bit */
            float dither = user_lut_bayer4_unit(x, y);
            px[0] = lut_clamp_u8((int)floorf(clamp01_f(out_r) * 255.0f + dither));
            px[1] = lut_clamp_u8((int)floorf(clamp01_f(out_g) * 255.0f + dither));
            px[2] = lut_clamp_u8((int)floorf(clamp01_f(out_b) * 255.0f + dither));
            px += args->channels;
        }
    }
}

static void* user_lut_color_worker_main(void* arg) {
    user_lut_grade_color_rows((const UserLutColorArgs*)arg);
    return NULL;
}

static void user_lut_grade_color_mt(const UserLutSlot* slot,
                                    uint8_t* data,
                                    uint32_t width,
                                    uint32_t height,
                                    uint32_t channels,
                                    uint32_t stride,
                                    GradeTuning tuning,
                                    int is_p3) {
    if (!slot || !slot->valid || !slot->q15_rgb) return;
    float intensity = clamp01_f(slot->intensity);
    float halation = clamp01_f(slot->halation);
    float fade = clamp01_f(slot->fade);
    float vignette = clamp01_f(slot->vignette);
    int has_color_tuning = (fabsf(tuning.contrast) > 0.005f ||
                            fabsf(tuning.shadows) > 0.005f ||
                            fabsf(tuning.highlights) > 0.005f ||
                            fabsf(tuning.vibrance) > 0.005f ||
                            fabsf(tuning.tint) > 0.005f ||
                            fabsf(tuning.warmth) > 0.005f);
    int has_polish = (halation > 0.001f || fade > 0.001f || vignette > 0.001f);
    if (intensity <= 0.001f && !has_color_tuning && !has_polish) return;

    pthread_once(&s_srgb_tab_once, init_srgb_transfer_tables);

    float wb_r = 1.0f, wb_g = 1.0f, wb_b = 1.0f;
    int has_wb = (fabsf(tuning.warmth) > 0.005f || fabsf(tuning.tint) > 0.005f);
    if (has_wb) {
        compute_prelut_wb_gains(fminf(1.0f, fmaxf(-1.0f, tuning.warmth)),
                                fminf(1.0f, fmaxf(-1.0f, tuning.tint)),
                                &wb_r, &wb_g, &wb_b);
    }

    float* halo_map = NULL;
    uint32_t halo_w = 0, halo_h = 0, halo_ds = 8;
    if (halation > 0.001f) {
        halo_map = build_halation_glow_map(data, width, height, channels, stride,
                                           &halo_w, &halo_h, &halo_ds);
    }

    UserLutColorArgs base_args = {
        .slot = slot,
        .data = data,
        .width = width,
        .height = height,
        .y_start = 0,
        .y_end = height,
        .channels = channels,
        .stride = stride,
        .intensity = intensity,
        .wb_r = wb_r,
        .wb_g = wb_g,
        .wb_b = wb_b,
        .shadows = fminf(1.0f, fmaxf(-1.0f, tuning.shadows)),
        .highlights = fminf(1.0f, fmaxf(-1.0f, tuning.highlights)),
        .contrast = fminf(1.0f, fmaxf(-1.0f, tuning.contrast)),
        .vibrance = fminf(1.0f, fmaxf(-1.0f, tuning.vibrance)),
        .halation = halation,
        .fade = fade,
        .vignette = vignette,
        .halo_map = halo_map,
        .halo_w = halo_w,
        .halo_h = halo_h,
        .halo_ds = halo_ds,
        .has_wb = has_wb,
        .is_p3 = is_p3
    };

    if (height < 256 || (size_t)width * height < 262144) {
        user_lut_grade_color_rows(&base_args);
        free(halo_map);
        return;
    }

    const int num_threads = 4;
    pthread_t threads[4];
    UserLutColorArgs args[4];
    uint32_t chunk = height / num_threads;
    int launched = 0;
    for (int t = 0; t < num_threads; t++) {
        args[t] = base_args;
        args[t].y_start = (uint32_t)t * chunk;
        args[t].y_end = (t == num_threads - 1) ? height : args[t].y_start + chunk;
        if (t < num_threads - 1) {
            if (pthread_create(&threads[launched], NULL, user_lut_color_worker_main, &args[t]) == 0) {
                launched++;
            } else {
                user_lut_color_worker_main(&args[t]);
            }
        } else {
            user_lut_color_worker_main(&args[t]);
        }
    }
    for (int t = 0; t < launched; t++) {
        pthread_join(threads[t], NULL);
    }
    free(halo_map);
}

static void user_lut_grade_yuv420(const UserLutSlot* slot,
                                  uint8_t* y_plane, uint32_t y_stride,
                                  uint8_t* uv_plane, uint32_t uv_stride,
                                  uint32_t width, uint32_t height, int is_nv21) {
    if (!slot || !slot->valid || !slot->q15_rgb || slot->intensity <= 0.001f) return;
    UserLutTables tables;
    user_lut_build_tables(slot, &tables);
    int intensity_q8 = (int)lroundf(clamp01_f(slot->intensity) * 256.0f);
    if (intensity_q8 <= 0) return;
    if (intensity_q8 > 256) intensity_q8 = 256;

    for (uint32_t y = 0; y + 1 < height; y += 2) {
        uint8_t* y_row0 = y_plane + (size_t)y * y_stride;
        uint8_t* y_row1 = y_plane + (size_t)(y + 1) * y_stride;
        uint8_t* uv_row = uv_plane + (size_t)(y >> 1) * uv_stride;
        for (uint32_t x = 0; x + 1 < width; x += 2) {
            int cb = (int)uv_row[is_nv21 ? x + 1 : x] - 128;
            int cr = (int)uv_row[is_nv21 ? x : x + 1] - 128;
            int r_uv = (359 * cr) >> 8;
            int g_uv = (88 * cb + 183 * cr) >> 8;
            int b_uv = (454 * cb) >> 8;

            int sum_cb = 0, sum_cr = 0;
            uint8_t* y_ptrs[4] = { &y_row0[x], &y_row0[x + 1], &y_row1[x], &y_row1[x + 1] };
            for (int k = 0; k < 4; k++) {
                int yv = *y_ptrs[k];
                int r0 = lut_clamp_u8(yv + r_uv);
                int g0 = lut_clamp_u8(yv - g_uv);
                int b0 = lut_clamp_u8(yv + b_uv);
                uint32_t px_x = x + (uint32_t)(k & 1);
                uint32_t px_y = y + (uint32_t)(k >> 1);
                int bias = user_lut_bayer4_bias_q8(px_x, px_y);
                uint8_t r1, g1, b1;
                user_lut_eval_rgb_dither(slot, &tables, r0, g0, b0, intensity_q8, bias, &r1, &g1, &b1);
                *y_ptrs[k] = lut_clamp_u8((77 * r1 + 150 * g1 + 29 * b1 + 128) >> 8);
                sum_cb += ((-43 * r1 - 85 * g1 + 128 * b1) >> 8) + 128;
                sum_cr += ((128 * r1 - 107 * g1 - 21 * b1) >> 8) + 128;
            }
            uint8_t avg_u = lut_clamp_u8((sum_cb + 2) >> 2);
            uint8_t avg_v = lut_clamp_u8((sum_cr + 2) >> 2);
            uv_row[is_nv21 ? x + 1 : x] = avg_u;
            uv_row[is_nv21 ? x : x + 1] = avg_v;
        }
    }
}

JNIEXPORT jboolean JNICALL
Java_com_google_android_patch_cameralooks_TomteLutManager_nativeSetUserLut(
    JNIEnv* env, jclass clazz, jint lookId, jint size,
    jfloatArray domainMin, jfloatArray domainMax, jfloat intensity, jfloatArray rgbData) {
    (void)clazz;
    if (!is_user_lut_id(lookId) || !rgbData || size < USER_LUT_MIN_SIZE || size > USER_LUT_MAX_SIZE) {
        return JNI_FALSE;
    }
    jsize expected = size * size * size * 3;
    if ((*env)->GetArrayLength(env, rgbData) < expected) {
        return JNI_FALSE;
    }
    float dmin[3] = {0.0f, 0.0f, 0.0f};
    float dmax[3] = {1.0f, 1.0f, 1.0f};
    if (domainMin && (*env)->GetArrayLength(env, domainMin) >= 3) {
        (*env)->GetFloatArrayRegion(env, domainMin, 0, 3, dmin);
    }
    if (domainMax && (*env)->GetArrayLength(env, domainMax) >= 3) {
        (*env)->GetFloatArrayRegion(env, domainMax, 0, 3, dmax);
    }
    jfloat* data = (*env)->GetFloatArrayElements(env, rgbData, NULL);
    if (!data) return JNI_FALSE;

    pthread_mutex_lock(&s_grade_lock);
    uint32_t next_gen = ++s_user_lut_gen_counter;
    int ok = populate_user_lut_slot(&s_user_luts[lookId - USER_LUT_BASE_ID],
                                    size, dmin, dmax, intensity, data, next_gen);
    pthread_mutex_unlock(&s_grade_lock);

    (*env)->ReleaseFloatArrayElements(env, rgbData, data, JNI_ABORT);
    return ok ? JNI_TRUE : JNI_FALSE;
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteLutManager_nativeClearUserLut(
    JNIEnv* env, jclass clazz, jint lookId) {
    (void)env; (void)clazz;
    if (!is_user_lut_id(lookId)) return;
    pthread_mutex_lock(&s_grade_lock);
    free_user_lut_slot(&s_user_luts[lookId - USER_LUT_BASE_ID]);
    s_user_lut_gen_counter++;
    pthread_mutex_unlock(&s_grade_lock);
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteLutManager_nativeSetUserLutIntensity(
    JNIEnv* env, jclass clazz, jint lookId, jfloat intensity) {
    (void)env; (void)clazz;
    if (!is_user_lut_id(lookId)) return;
    pthread_mutex_lock(&s_grade_lock);
    UserLutSlot* slot = &s_user_luts[lookId - USER_LUT_BASE_ID];
    if (slot->valid) {
        slot->intensity = clamp01_f(intensity);
    }
    pthread_mutex_unlock(&s_grade_lock);
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteLutManager_nativeSetUserLutPolish(
    JNIEnv* env, jclass clazz, jint lookId, jfloat halation, jfloat fade, jfloat vignette) {
    (void)env; (void)clazz;
    if (!is_user_lut_id(lookId)) return;
    pthread_mutex_lock(&s_grade_lock);
    UserLutSlot* slot = &s_user_luts[lookId - USER_LUT_BASE_ID];
    if (slot->valid) {
        slot->halation = clamp01_f(halation);
        slot->fade = clamp01_f(fade);
        slot->vignette = clamp01_f(vignette);
    }
    pthread_mutex_unlock(&s_grade_lock);
}

JNIEXPORT jboolean JNICALL
Java_com_google_android_patch_cameralooks_TomteLutManager_nativeGradePreviewPixelsPolished(
    JNIEnv* env, jclass clazz, jint lookId, jintArray pixels, jint width, jint height,
    jfloat intensity, jfloat halation, jfloat fade, jfloat vignette) {
    (void)clazz;
    if (!is_user_lut_id(lookId) || !pixels || width <= 0 || height <= 0) return JNI_FALSE;
    jlong total = (jlong)width * (jlong)height;
    if (total <= 0 || (*env)->GetArrayLength(env, pixels) < total) return JNI_FALSE;

    UserLutSlot local_slot = {0};
    pthread_mutex_lock(&s_grade_lock);
    int ok = clone_user_lut_cpu(lookId, &local_slot);
    pthread_mutex_unlock(&s_grade_lock);
    if (!ok) return JNI_FALSE;

    local_slot.intensity = clamp01_f(intensity);
    local_slot.halation = clamp01_f(halation);
    local_slot.fade = clamp01_f(fade);
    local_slot.vignette = clamp01_f(vignette);

    jint* argb = (*env)->GetIntArrayElements(env, pixels, NULL);
    uint8_t* rgb = (uint8_t*)malloc((size_t)total * 3u);
    if (!argb || !rgb) {
        if (argb) (*env)->ReleaseIntArrayElements(env, pixels, argb, JNI_ABORT);
        free(rgb);
        free_user_lut_slot(&local_slot);
        return JNI_FALSE;
    }

    for (jlong i = 0; i < total; i++) {
        uint32_t px = (uint32_t)argb[i];
        rgb[i * 3 + 0] = (uint8_t)((px >> 16) & 0xFFu);
        rgb[i * 3 + 1] = (uint8_t)((px >> 8) & 0xFFu);
        rgb[i * 3 + 2] = (uint8_t)(px & 0xFFu);
    }

    GradeTuning zero_tuning = { .sharpness = 1.0f };
    user_lut_grade_color_mt(&local_slot, rgb, (uint32_t)width, (uint32_t)height, 3u,
                            (uint32_t)width * 3u, zero_tuning, 0);

    for (jlong i = 0; i < total; i++) {
        uint32_t a = (uint32_t)argb[i] & 0xFF000000u;
        argb[i] = (jint)(a | ((uint32_t)rgb[i * 3 + 0] << 16) |
                         ((uint32_t)rgb[i * 3 + 1] << 8) |
                         (uint32_t)rgb[i * 3 + 2]);
    }

    free(rgb);
    (*env)->ReleaseIntArrayElements(env, pixels, argb, 0);
    free_user_lut_slot(&local_slot);
    return JNI_TRUE;
}

JNIEXPORT jboolean JNICALL
Java_com_google_android_patch_cameralooks_TomteLutManager_nativeGradePreviewPixels(
    JNIEnv* env, jclass clazz, jint lookId, jintArray pixels, jint count, jfloat intensity) {
    (void)clazz;
    if (!is_user_lut_id(lookId) || !pixels || count <= 0) return JNI_FALSE;
    if ((*env)->GetArrayLength(env, pixels) < count) return JNI_FALSE;

    UserLutSlot local_slot = {0};
    pthread_mutex_lock(&s_grade_lock);
    int ok = clone_user_lut_cpu(lookId, &local_slot);
    pthread_mutex_unlock(&s_grade_lock);
    if (!ok) return JNI_FALSE;

    jint* argb = (*env)->GetIntArrayElements(env, pixels, NULL);
    if (!argb) {
        free_user_lut_slot(&local_slot);
        return JNI_FALSE;
    }

    UserLutTables tables;
    user_lut_build_tables(&local_slot, &tables);
    int intensity_q8 = (int)lroundf(clamp01_f(intensity) * 256.0f);
    if (intensity_q8 < 0) intensity_q8 = 0;
    if (intensity_q8 > 256) intensity_q8 = 256;

    for (jint i = 0; i < count; i++) {
        uint32_t px = (uint32_t)argb[i];
        int r = (px >> 16) & 0xFF;
        int g = (px >> 8) & 0xFF;
        int b = px & 0xFF;
        uint32_t x = (uint32_t)(i % 160);
        uint32_t y = (uint32_t)(i / 160);
        int bias = user_lut_bayer4_bias_q8(x, y);
        uint8_t rr, gg, bb;
        user_lut_eval_rgb_dither(&local_slot, &tables, r, g, b, intensity_q8, bias, &rr, &gg, &bb);
        argb[i] = (jint)((px & 0xFF000000U) | ((uint32_t)rr << 16) | ((uint32_t)gg << 8) | (uint32_t)bb);
    }

    (*env)->ReleaseIntArrayElements(env, pixels, argb, 0);
    free_user_lut_slot(&local_slot);
    return JNI_TRUE;
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeSetFineTuning(
    JNIEnv *env, jclass clazz, jfloat contrast, jfloat shadows, jfloat highlights, jfloat vibrance, jfloat tint, jfloat warmth, jfloat sharpness) {
    (void)env; (void)clazz;
    pthread_mutex_lock(&s_grade_lock);
    s_viewfinder_tuning = (GradeTuning){contrast, shadows, highlights, vibrance, tint, warmth, sharpness};
    pthread_mutex_unlock(&s_grade_lock);
}

typedef struct {
    EGLDisplay display;
    EGLContext context;
    EGLSurface surface;
    int is_es3;
    GLuint program;
    GLuint lut_program;
    GLuint lut_program_es3;
    GLuint lut_texture;
    GLuint lut_texture_3d;
    int lut_loaded_look_id;
    uint32_t lut_loaded_gen;
    int lut_size;
    int lut_atlas_cols;
    int lut_atlas_rows;
    jlong output_layer;
    int64_t retry_started_ms;
    PFNEGLGETNATIVECLIENTBUFFERANDROIDPROC native_buffer;
    PFNGLEGLIMAGETARGETTEXTURE2DOESPROC image_target;
} PreviewRenderer;

static pthread_key_t s_preview_key;
static pthread_once_t s_preview_key_once = PTHREAD_ONCE_INIT;
static int s_preview_key_error;

static void destroy_preview_renderer(void* data) {
    PreviewRenderer* renderer = data;
    if (renderer->context != EGL_NO_CONTEXT && renderer->surface != EGL_NO_SURFACE &&
        eglMakeCurrent(renderer->display, renderer->surface, renderer->surface, renderer->context)) {
        if (renderer->program) glDeleteProgram(renderer->program);
        if (renderer->lut_program) glDeleteProgram(renderer->lut_program);
        if (renderer->lut_program_es3) glDeleteProgram(renderer->lut_program_es3);
        if (renderer->lut_texture) glDeleteTextures(1, &renderer->lut_texture);
        if (renderer->lut_texture_3d) glDeleteTextures(1, &renderer->lut_texture_3d);
        eglMakeCurrent(renderer->display, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
    } else if (eglGetCurrentContext() == renderer->context) {
        eglMakeCurrent(renderer->display, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
    }
    if (renderer->context != EGL_NO_CONTEXT) eglDestroyContext(renderer->display, renderer->context);
    if (renderer->surface != EGL_NO_SURFACE) eglDestroySurface(renderer->display, renderer->surface);
    free(renderer);
}

static void create_preview_key(void) {
    s_preview_key_error = pthread_key_create(&s_preview_key, destroy_preview_renderer);
}

static GLuint compile_preview_shader(GLenum type, const char* source) {
    GLuint shader = glCreateShader(type);
    glShaderSource(shader, 1, &source, NULL);
    glCompileShader(shader);
    GLint compiled;
    glGetShaderiv(shader, GL_COMPILE_STATUS, &compiled);
    if (compiled) return shader;
    glDeleteShader(shader);
    return 0;
}

static GLuint create_preview_program(void) {
    static const char vertex_source[] =
        "attribute vec2 position; varying vec2 uv;"
        "void main() { uv = position * 0.5 + 0.5; gl_Position = vec4(position, 0.0, 1.0); }";
    static const char fragment_source[] =
        "#extension GL_OES_EGL_image_external : require\n"
        "precision mediump float; varying vec2 uv;"
        "uniform samplerExternalOES frame; uniform sampler2D curve;"
        "uniform float saturation; uniform vec3 tint;"
        "void main() {"
        "  vec3 rgb = texture2D(frame, uv).rgb;"
        "  float luma = dot(rgb, vec3(0.30078125, 0.5859375, 0.11328125));"
        "  vec3 weights = texture2D(curve, vec2((luma * 255.0 + 0.5) / 256.0, 0.5)).rgb;"
        "  float sat = mix(saturation, 1.0, (1.0 - weights.b) * step(1.0, saturation));"
        "  gl_FragColor = vec4(clamp(vec3(weights.r) + (rgb - luma) * sat + tint * weights.g, 0.0, 1.0), 1.0);"
        "}";
    GLuint vertex = compile_preview_shader(GL_VERTEX_SHADER, vertex_source);
    GLuint fragment = compile_preview_shader(GL_FRAGMENT_SHADER, fragment_source);
    GLuint program = 0;
    if (vertex && fragment) {
        program = glCreateProgram();
        glAttachShader(program, vertex);
        glAttachShader(program, fragment);
        glBindAttribLocation(program, 0, "position");
        glLinkProgram(program);
        GLint linked;
        glGetProgramiv(program, GL_LINK_STATUS, &linked);
        if (!linked) {
            glDeleteProgram(program);
            program = 0;
        }
    }
    if (vertex) glDeleteShader(vertex);
    if (fragment) glDeleteShader(fragment);
    return program;
}

static GLuint link_preview_program(const char* vertex_source, const char* fragment_source) {
    GLuint vertex = compile_preview_shader(GL_VERTEX_SHADER, vertex_source);
    GLuint fragment = compile_preview_shader(GL_FRAGMENT_SHADER, fragment_source);
    GLuint program = 0;
    if (vertex && fragment) {
        program = glCreateProgram();
        glAttachShader(program, vertex);
        glAttachShader(program, fragment);
        glBindAttribLocation(program, 0, "position");
        glLinkProgram(program);
        GLint linked;
        glGetProgramiv(program, GL_LINK_STATUS, &linked);
        if (!linked) {
            glDeleteProgram(program);
            program = 0;
        }
    }
    if (vertex) glDeleteShader(vertex);
    if (fragment) glDeleteShader(fragment);
    return program;
}

static GLuint create_user_lut_preview_program_es3(void) {
    static const char vertex_source[] =
        "#version 300 es\n"
        "in vec2 position;\n"
        "out vec2 uv;\n"
        "void main() { uv = position * 0.5 + 0.5; gl_Position = vec4(position, 0.0, 1.0); }";
    static const char fragment_source[] =
        "#version 300 es\n"
        "#extension GL_OES_EGL_image_external_essl3 : require\n"
        "precision highp float;\n"
        "precision highp sampler3D;\n"
        "in vec2 uv;\n"
        "out vec4 fragColor;\n"
        "uniform samplerExternalOES frame;\n"
        "uniform sampler3D lut3d;\n"
        "uniform float lutSize;\n"
        "uniform vec3 domMin;\n"
        "uniform vec3 domInvRange;\n"
        "uniform float lutIntensity;\n"
        "uniform vec3 preWB;\n"
        "uniform vec4 toneParams;\n" /* x=shadows, y=highlights, z=contrast, w=vibrance */
        "uniform vec4 polishParams;\n" /* x=halation, y=fade, z=vignette, w=0 */
        "uniform vec2 frameInvDim;\n"
        "uniform vec2 normScale;\n"
        "uniform int isP3;\n"
        "vec3 srgbToLin(vec3 c) {\n"
        "  vec3 lo = c / 12.92;\n"
        "  vec3 hi = pow(max((c + 0.055) / 1.055, vec3(0.04045)), vec3(2.4));\n"
        "  return mix(lo, hi, step(vec3(0.04045), c));\n"
        "}\n"
        "vec3 linToSrgb(vec3 c) {\n"
        "  vec3 lo = c * 12.92;\n"
        "  vec3 hi = 1.055 * pow(max(c, vec3(0.0031308)), vec3(1.0 / 2.4)) - 0.055;\n"
        "  return mix(lo, hi, step(vec3(0.0031308), c));\n"
        "}\n"
        "float zoneW(float t) {\n"
        "  float a = 4.0 * t * (1.0 - t);\n"
        "  return a * a;\n"
        "}\n"
        "float haloWeight(vec3 c) {\n"
        "  float lum = dot(c, vec3(0.2126, 0.7152, 0.0722));\n"
        "  float peak = max(c.r, max(c.g, c.b));\n"
        "  float energy = mix(lum, peak, 0.35);\n"
        "  float t = clamp((energy - 0.42) / 0.54, 0.0, 1.0);\n"
        "  return t * t * (1.85 - 0.85 * t);\n"
        "}\n"
        "vec3 sampleLutTetra(vec3 n) {\n"
        "  vec3 c = clamp((n - domMin) * domInvRange, 0.0, 1.0) * (lutSize - 1.0);\n"
        "  int maxI = int(lutSize) - 2;\n"
        "  ivec3 b = clamp(ivec3(floor(c)), ivec3(0), ivec3(maxI));\n"
        "  vec3 f = c - vec3(b);\n"
        "  vec3 p0 = texelFetch(lut3d, b, 0).rgb;\n"
        "  vec3 p3 = texelFetch(lut3d, b + ivec3(1, 1, 1), 0).rgb;\n"
        "  vec3 pa, pb;\n"
        "  float w1, w2, w3;\n"
        "  if (f.r >= f.g) {\n"
        "    if (f.g >= f.b) {\n"
        "      pa = texelFetch(lut3d, b + ivec3(1, 0, 0), 0).rgb;\n"
        "      pb = texelFetch(lut3d, b + ivec3(1, 1, 0), 0).rgb;\n"
        "      w1 = f.r; w2 = f.g; w3 = f.b;\n"
        "    } else if (f.r >= f.b) {\n"
        "      pa = texelFetch(lut3d, b + ivec3(1, 0, 0), 0).rgb;\n"
        "      pb = texelFetch(lut3d, b + ivec3(1, 0, 1), 0).rgb;\n"
        "      w1 = f.r; w2 = f.b; w3 = f.g;\n"
        "    } else {\n"
        "      pa = texelFetch(lut3d, b + ivec3(0, 0, 1), 0).rgb;\n"
        "      pb = texelFetch(lut3d, b + ivec3(1, 0, 1), 0).rgb;\n"
        "      w1 = f.b; w2 = f.r; w3 = f.g;\n"
        "    }\n"
        "  } else {\n"
        "    if (f.b > f.g) {\n"
        "      pa = texelFetch(lut3d, b + ivec3(0, 0, 1), 0).rgb;\n"
        "      pb = texelFetch(lut3d, b + ivec3(0, 1, 1), 0).rgb;\n"
        "      w1 = f.b; w2 = f.g; w3 = f.r;\n"
        "    } else if (f.b > f.r) {\n"
        "      pa = texelFetch(lut3d, b + ivec3(0, 1, 0), 0).rgb;\n"
        "      pb = texelFetch(lut3d, b + ivec3(0, 1, 1), 0).rgb;\n"
        "      w1 = f.g; w2 = f.b; w3 = f.r;\n"
        "    } else {\n"
        "      pa = texelFetch(lut3d, b + ivec3(0, 1, 0), 0).rgb;\n"
        "      pb = texelFetch(lut3d, b + ivec3(1, 1, 0), 0).rgb;\n"
        "      w1 = f.g; w2 = f.r; w3 = f.b;\n"
        "    }\n"
        "  }\n"
        "  return p0 + (pa - p0) * w1 + (pb - pa) * w2 + (p3 - pb) * w3;\n"
        "}\n"
        "void main() {\n"
        "  vec3 baseRgb = texture(frame, uv).rgb;\n"
        "  vec3 rgb = baseRgb;\n"
        "  vec3 res = vec3(0.0);\n"
        "  if (isP3 != 0) {\n"
        "    vec3 lin = srgbToLin(rgb);\n"
        "    vec3 sr = vec3(\n"
        "      1.2249401 * lin.r - 0.2249402 * lin.g,\n"
        "      -0.0420569 * lin.r + 1.0420569 * lin.g,\n"
        "      -0.0196376 * lin.r - 0.0786361 * lin.g + 1.0982736 * lin.b);\n"
        "    vec3 cr = clamp(sr, 0.0, 1.0);\n"
        "    res = sr - cr;\n"
        "    rgb = linToSrgb(cr);\n"
        "  }\n"
        "  vec3 linWB = srgbToLin(rgb) * preWB;\n"
        "  float maxC = max(linWB.r, max(linWB.g, linWB.b));\n"
        "  if (maxC > 1.0) {\n"
        "    float lumL = dot(linWB, vec3(0.2126, 0.7152, 0.0722));\n"
        "    if (lumL >= 1.0) linWB /= maxC;\n"
        "    else linWB = vec3(lumL) + (linWB - vec3(lumL)) * ((1.0 - lumL) / max(maxC - lumL, 1e-5));\n"
        "  }\n"
        "  rgb = linToSrgb(clamp(linWB, 0.0, 1.0));\n"
        "  float lum = dot(rgb, vec3(0.2126, 0.7152, 0.0722));\n"
        "  float zd = (lum < 0.5)\n"
        "    ? (0.15 * toneParams.x * zoneW(lum * 2.0))\n"
        "    : ((0.16 * toneParams.y - 0.045 * lutIntensity) * zoneW((lum - 0.5) * 2.0));\n"
        "  float yNew = clamp(lum + zd, 0.0, 1.0);\n"
        "  float ratio = yNew / max(lum, 1e-4);\n"
        "  vec3 pre = clamp(rgb * mix(1.0, ratio, 0.65) + vec3(yNew - lum) * 0.35, 0.0, 1.0);\n"
        "  vec3 graded = (lutIntensity > 0.001) ? mix(pre, sampleLutTetra(pre), lutIntensity) : pre;\n"
        "  float lumG = dot(graded, vec3(0.2126, 0.7152, 0.0722));\n"
        "  float yC = clamp(lumG + 1.15 * toneParams.z * lumG * (1.0 - lumG) * (lumG - 0.5), 0.0, 1.0);\n"
        "  float hw = clamp((1.0 - yC) / 0.28, 0.0, 1.0);\n"
        "  float sw = (yC > 0.72) ? (hw * hw) : 1.0;\n"
        "  float sat = (toneParams.w >= 0.0) ? (1.0 + 0.65 * toneParams.w * sw) : (1.0 + 0.65 * toneParams.w);\n"
        "  vec3 outSrgb = clamp(vec3(yC) + (graded - vec3(lumG)) * sat, 0.0, 1.0);\n"
        "  if (polishParams.x > 0.001) {\n"
        "    vec2 invScale = 1.0 / max(normScale, vec2(0.05));\n"
        "    vec2 d1 = invScale * (0.0045 * 0.7071);\n"
        "    vec2 r2 = invScale * 0.0135;\n"
        "    float kw = haloWeight(baseRgb) * 0.20\n"
        "      + 0.11 * (\n"
        "          haloWeight(texture(frame, clamp(uv + vec2( d1.x,  d1.y), 0.0, 1.0)).rgb) +\n"
        "          haloWeight(texture(frame, clamp(uv + vec2(-d1.x,  d1.y), 0.0, 1.0)).rgb) +\n"
        "          haloWeight(texture(frame, clamp(uv + vec2( d1.x, -d1.y), 0.0, 1.0)).rgb) +\n"
        "          haloWeight(texture(frame, clamp(uv + vec2(-d1.x, -d1.y), 0.0, 1.0)).rgb))\n"
        "      + 0.09 * (\n"
        "          haloWeight(texture(frame, clamp(uv + vec2( r2.x, 0.0), 0.0, 1.0)).rgb) +\n"
        "          haloWeight(texture(frame, clamp(uv + vec2(-r2.x, 0.0), 0.0, 1.0)).rgb) +\n"
        "          haloWeight(texture(frame, clamp(uv + vec2(0.0,  r2.y), 0.0, 1.0)).rgb) +\n"
        "          haloWeight(texture(frame, clamp(uv + vec2(0.0, -r2.y), 0.0, 1.0)).rgb));\n"
        "    float hg = kw * polishParams.x * 0.52;\n"
        "    vec3 halo = vec3(hg, hg * 0.56, hg * 0.22);\n"
        "    outSrgb = clamp(outSrgb + halo * (1.0 - 0.65 * outSrgb), 0.0, 1.0);\n"
        "  }\n"
        "  if (polishParams.z > 0.001) {\n"
        "    float dist = length((uv - vec2(0.5)) * normScale);\n"
        "    outSrgb *= (1.0 - polishParams.z * 0.44 * smoothstep(0.18, 0.64, dist));\n"
        "  }\n"
        "  if (polishParams.y > 0.001) {\n"
        "    float lift = polishParams.y * 0.075;\n"
        "    outSrgb = lift + outSrgb * (1.0 - lift);\n"
        "  }\n"
        "  vec3 outRgb = outSrgb;\n"
        "  if (isP3 != 0) {\n"
        "    vec3 ol = srgbToLin(outSrgb) + res * 0.65;\n"
        "    vec3 p3 = clamp(vec3(\n"
        "      0.8224621 * ol.r + 0.1775380 * ol.g,\n"
        "      0.0331942 * ol.r + 0.9668058 * ol.g,\n"
        "      0.0170826 * ol.r + 0.0723974 * ol.g + 0.9105200 * ol.b), 0.0, 1.0);\n"
        "    outRgb = linToSrgb(p3);\n"
        "  }\n"
        "  const float bayer[16] = float[16](0.0,8.0,2.0,10.0, 12.0,4.0,14.0,6.0, 3.0,11.0,1.0,9.0, 15.0,7.0,13.0,5.0);\n"
        "  ivec2 p = ivec2(gl_FragCoord.xy) & 3;\n"
        "  float dither = (bayer[p.y * 4 + p.x] - 7.5) / (16.0 * 255.0);\n"
        "  fragColor = vec4(clamp(outRgb + dither, 0.0, 1.0), 1.0);\n"
        "}";
    return link_preview_program(vertex_source, fragment_source);
}

static GLuint create_user_lut_preview_program(void) {
    static const char vertex_source[] =
        "attribute vec2 position; varying vec2 uv;"
        "void main() { uv = position * 0.5 + 0.5; gl_Position = vec4(position, 0.0, 1.0); }";
    static const char fragment_source[] =
        "#extension GL_OES_EGL_image_external : require\n"
        "#ifdef GL_FRAGMENT_PRECISION_HIGH\nprecision highp float;\n#else\nprecision mediump float;\n#endif\n"
        "varying vec2 uv;"
        "uniform samplerExternalOES frame;"
        "uniform sampler2D lutAtlas;"
        "uniform float lutSize;"
        "uniform vec2 atlasGrid;"
        "uniform vec2 atlasInvDim;"
        "uniform vec3 domMin;"
        "uniform vec3 domInvRange;"
        "uniform float lutIntensity;"
        "uniform vec3 preWB;"
        "uniform vec4 toneParams;"
        "uniform vec4 polishParams;"
        "uniform vec2 frameInvDim;"
        "uniform vec2 normScale;"
        "uniform int isP3;"
        "vec3 srgbToLin(vec3 c) {"
        "  vec3 lo = c / 12.92;"
        "  vec3 hi = pow(max((c + 0.055) / 1.055, vec3(0.04045)), vec3(2.4));"
        "  return mix(lo, hi, step(vec3(0.04045), c));"
        "}"
        "vec3 linToSrgb(vec3 c) {"
        "  vec3 lo = c * 12.92;"
        "  vec3 hi = 1.055 * pow(max(c, vec3(0.0031308)), vec3(1.0 / 2.4)) - 0.055;"
        "  return mix(lo, hi, step(vec3(0.0031308), c));"
        "}"
        "float zoneW(float t) { float a = 4.0 * t * (1.0 - t); return a * a; }"
        "float haloWeight(vec3 c) {"
        "  float lum = dot(c, vec3(0.2126, 0.7152, 0.0722));"
        "  float peak = max(c.r, max(c.g, c.b));"
        "  float energy = mix(lum, peak, 0.35);"
        "  float t = clamp((energy - 0.42) / 0.54, 0.0, 1.0);"
        "  return t * t * (1.85 - 0.85 * t);"
        "}"
        "vec3 sampleSlice(float sliceIdx, vec2 rgScaled) {"
        "  float col = mod(sliceIdx, atlasGrid.x);"
        "  float row = floor(sliceIdx / atlasGrid.x);"
        "  vec2 px = vec2(col * lutSize, row * lutSize) + vec2(0.5) + rgScaled;"
        "  return texture2D(lutAtlas, px * atlasInvDim).rgb;"
        "}"
        "void main() {"
        "  vec3 baseRgb = texture2D(frame, uv).rgb;"
        "  vec3 rgb = baseRgb;"
        "  vec3 res = vec3(0.0);"
        "  if (isP3 != 0) {"
        "    vec3 lin = srgbToLin(rgb);"
        "    vec3 sr = vec3(1.2249401*lin.r - 0.2249402*lin.g, -0.0420569*lin.r + 1.0420569*lin.g, -0.0196376*lin.r - 0.0786361*lin.g + 1.0982736*lin.b);"
        "    vec3 cr = clamp(sr, 0.0, 1.0); res = sr - cr; rgb = linToSrgb(cr);"
        "  }"
        "  vec3 linWB = srgbToLin(rgb) * preWB;"
        "  float maxC = max(linWB.r, max(linWB.g, linWB.b));"
        "  if (maxC > 1.0) {"
        "    float lumL = dot(linWB, vec3(0.2126, 0.7152, 0.0722));"
        "    if (lumL >= 1.0) linWB /= maxC;"
        "    else linWB = vec3(lumL) + (linWB - vec3(lumL)) * ((1.0 - lumL) / max(maxC - lumL, 1e-5));"
        "  }"
        "  rgb = linToSrgb(clamp(linWB, 0.0, 1.0));"
        "  float lum = dot(rgb, vec3(0.2126, 0.7152, 0.0722));"
        "  float zd = (lum < 0.5) ? (0.15 * toneParams.x * zoneW(lum * 2.0)) : ((0.16 * toneParams.y - 0.045 * lutIntensity) * zoneW((lum - 0.5) * 2.0));"
        "  float yNew = clamp(lum + zd, 0.0, 1.0);"
        "  float ratio = yNew / max(lum, 1e-4);"
        "  vec3 pre = clamp(rgb * mix(1.0, ratio, 0.65) + vec3(yNew - lum) * 0.35, 0.0, 1.0);"
        "  vec3 n = clamp((pre - domMin) * domInvRange, 0.0, 1.0);"
        "  float maxIdx = lutSize - 1.0;"
        "  vec2 rgScaled = n.rg * maxIdx;"
        "  float bScaled = n.b * maxIdx;"
        "  float b0 = floor(bScaled);"
        "  float b1 = min(b0 + 1.0, maxIdx);"
        "  float bf = bScaled - b0;"
        "  vec3 c0 = sampleSlice(b0, rgScaled);"
        "  vec3 c1 = sampleSlice(b1, rgScaled);"
        "  vec3 graded = mix(pre, mix(c0, c1, bf), lutIntensity);"
        "  float lumG = dot(graded, vec3(0.2126, 0.7152, 0.0722));"
        "  float yC = clamp(lumG + 1.15 * toneParams.z * lumG * (1.0 - lumG) * (lumG - 0.5), 0.0, 1.0);"
        "  float hw = clamp((1.0 - yC) / 0.28, 0.0, 1.0);"
        "  float sw = (yC > 0.72) ? (hw * hw) : 1.0;"
        "  float sat = (toneParams.w >= 0.0) ? (1.0 + 0.65 * toneParams.w * sw) : (1.0 + 0.65 * toneParams.w);"
        "  vec3 outRgb = clamp(vec3(yC) + (graded - vec3(lumG)) * sat, 0.0, 1.0);"
        "  if (polishParams.x > 0.001) {"
        "    vec2 invScale = 1.0 / max(normScale, vec2(0.05));"
        "    vec2 d1 = invScale * (0.0045 * 0.7071);"
        "    vec2 r2 = invScale * 0.0135;"
        "    float kw = haloWeight(baseRgb) * 0.20"
        "      + 0.11 * ("
        "          haloWeight(texture2D(frame, clamp(uv + vec2( d1.x,  d1.y), 0.0, 1.0)).rgb) +"
        "          haloWeight(texture2D(frame, clamp(uv + vec2(-d1.x,  d1.y), 0.0, 1.0)).rgb) +"
        "          haloWeight(texture2D(frame, clamp(uv + vec2( d1.x, -d1.y), 0.0, 1.0)).rgb) +"
        "          haloWeight(texture2D(frame, clamp(uv + vec2(-d1.x, -d1.y), 0.0, 1.0)).rgb))"
        "      + 0.09 * ("
        "          haloWeight(texture2D(frame, clamp(uv + vec2( r2.x, 0.0), 0.0, 1.0)).rgb) +"
        "          haloWeight(texture2D(frame, clamp(uv + vec2(-r2.x, 0.0), 0.0, 1.0)).rgb) +"
        "          haloWeight(texture2D(frame, clamp(uv + vec2(0.0,  r2.y), 0.0, 1.0)).rgb) +"
        "          haloWeight(texture2D(frame, clamp(uv + vec2(0.0, -r2.y), 0.0, 1.0)).rgb));"
        "    float hg = kw * polishParams.x * 0.52;"
        "    vec3 halo = vec3(hg, hg * 0.56, hg * 0.22);"
        "    outRgb = clamp(outRgb + halo * (1.0 - 0.65 * outRgb), 0.0, 1.0);"
        "  }"
        "  if (polishParams.z > 0.001) {"
        "    float dist = length((uv - vec2(0.5)) * normScale);"
        "    outRgb *= (1.0 - polishParams.z * 0.44 * smoothstep(0.18, 0.64, dist));"
        "  }"
        "  if (polishParams.y > 0.001) {"
        "    float lift = polishParams.y * 0.075;"
        "    outRgb = lift + outRgb * (1.0 - lift);"
        "  }"
        "  if (isP3 != 0) {"
        "    vec3 ol = srgbToLin(outRgb) + res * 0.65;"
        "    vec3 p3 = clamp(vec3(0.8224621*ol.r + 0.1775380*ol.g, 0.0331942*ol.r + 0.9668058*ol.g, 0.0170826*ol.r + 0.0723974*ol.g + 0.9105200*ol.b), 0.0, 1.0);"
        "    outRgb = linToSrgb(p3);"
        "  }"
        "  gl_FragColor = vec4(outRgb, 1.0);"
        "}";
    return link_preview_program(vertex_source, fragment_source);
}

static PreviewRenderer* get_preview_renderer(void) {
    pthread_once(&s_preview_key_once, create_preview_key);
    if (s_preview_key_error) return NULL;
    PreviewRenderer* renderer = pthread_getspecific(s_preview_key);
    if (renderer) return renderer;

    renderer = calloc(1, sizeof(*renderer));
    if (!renderer) return NULL;
    renderer->display = eglGetDisplay(EGL_DEFAULT_DISPLAY);
    renderer->context = EGL_NO_CONTEXT;
    renderer->surface = EGL_NO_SURFACE;
    renderer->native_buffer = (PFNEGLGETNATIVECLIENTBUFFERANDROIDPROC)eglGetProcAddress("eglGetNativeClientBufferANDROID");
    renderer->image_target = (PFNGLEGLIMAGETARGETTEXTURE2DOESPROC)eglGetProcAddress("glEGLImageTargetTexture2DOES");
    const EGLint config_attrs_es3[] = {
        EGL_SURFACE_TYPE, EGL_PBUFFER_BIT, EGL_RENDERABLE_TYPE, EGL_OPENGL_ES3_BIT_KHR,
        EGL_RED_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_BLUE_SIZE, 8, EGL_ALPHA_SIZE, 8, EGL_NONE
    };
    const EGLint config_attrs_es2[] = {
        EGL_SURFACE_TYPE, EGL_PBUFFER_BIT, EGL_RENDERABLE_TYPE, EGL_OPENGL_ES2_BIT,
        EGL_RED_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_BLUE_SIZE, 8, EGL_ALPHA_SIZE, 8, EGL_NONE
    };
    const EGLint surface_attrs[] = {EGL_WIDTH, 1, EGL_HEIGHT, 1, EGL_NONE};
    const EGLint context_attrs_es3[] = {EGL_CONTEXT_CLIENT_VERSION, 3, EGL_NONE};
    const EGLint context_attrs_es2[] = {EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE};
    EGLConfig config;
    EGLint count = 0;
    if (renderer->native_buffer && renderer->image_target && eglInitialize(renderer->display, NULL, NULL)) {
        if (eglChooseConfig(renderer->display, config_attrs_es3, &config, 1, &count) && count > 0) {
            renderer->surface = eglCreatePbufferSurface(renderer->display, config, surface_attrs);
            renderer->context = eglCreateContext(renderer->display, config, EGL_NO_CONTEXT, context_attrs_es3);
            if (renderer->surface != EGL_NO_SURFACE && renderer->context != EGL_NO_CONTEXT) {
                renderer->is_es3 = 1;
            } else {
                if (renderer->context != EGL_NO_CONTEXT) eglDestroyContext(renderer->display, renderer->context);
                if (renderer->surface != EGL_NO_SURFACE) eglDestroySurface(renderer->display, renderer->surface);
                renderer->context = EGL_NO_CONTEXT;
                renderer->surface = EGL_NO_SURFACE;
            }
        }
        if (!renderer->is_es3 &&
            eglChooseConfig(renderer->display, config_attrs_es2, &config, 1, &count) && count > 0) {
            renderer->surface = eglCreatePbufferSurface(renderer->display, config, surface_attrs);
            renderer->context = eglCreateContext(renderer->display, config, EGL_NO_CONTEXT, context_attrs_es2);
        }
    }
    if (pthread_setspecific(s_preview_key, renderer) != 0) {
        destroy_preview_renderer(renderer);
        return NULL;
    }
    return renderer;
}

static EGLImage import_preview_buffer(const PreviewRenderer* renderer, AHardwareBuffer* buffer) {
    const EGLAttrib attrs[] = {EGL_IMAGE_PRESERVED_KHR, EGL_TRUE, EGL_NONE};
    EGLClientBuffer client = renderer->native_buffer(buffer);
    if (!client) return EGL_NO_IMAGE;
    return eglCreateImage(renderer->display, EGL_NO_CONTEXT, EGL_NATIVE_BUFFER_ANDROID, client, attrs);
}

// NULL means the compositor should keep its current frame. A renderer that
// cannot recover promptly may show the camera buffer to keep the preview live.
static jobject retry_preview(PreviewRenderer* renderer, jobject source) {
    struct timespec now;
    if (clock_gettime(CLOCK_MONOTONIC, &now) != 0) return source;
    const int64_t now_ms = now.tv_sec * INT64_C(1000) + now.tv_nsec / 1000000;
    if (!renderer->retry_started_ms) renderer->retry_started_ms = now_ms;
    return now_ms - renderer->retry_started_ms < 250 ? NULL : source;
}

JNIEXPORT jobject JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeGradePreview(
    JNIEnv* env, jclass clazz, jobject source, jint look_id, jint dataspace, jlong output_layer) {
    (void)clazz;
    if (!source || !is_supported_look_id(look_id)) return source;
    const int transfer = (dataspace >> 22) & 31;
    if (transfer == 7 || transfer == 8) return source;  // PQ and HLG are outside the SDR grade.
    const int is_p3 = (((dataspace >> 16) & 63) == 10) ? 1 : 0;  // ADATASPACE_STANDARD_DCI_P3
    AHardwareBuffer* input = AHardwareBuffer_fromHardwareBuffer(env, source);
    if (!input) return source;
    AHardwareBuffer_Desc desc;
    AHardwareBuffer_describe(input, &desc);
    // Ignore the zoom minimap and buffers that cannot be sampled by the GPU.
    if (desc.width < 640 || desc.height < 480 || desc.layers != 1 ||
        !(desc.usage & AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE) ||
        (desc.usage & AHARDWAREBUFFER_USAGE_PROTECTED_CONTENT)) return source;

    PreviewRenderer* renderer = get_preview_renderer();
    if (!renderer || renderer->context == EGL_NO_CONTEXT || renderer->surface == EGL_NO_SURFACE) return source;
    if (renderer->output_layer != output_layer) {
        renderer->output_layer = output_layer;
        renderer->retry_started_ms = 0;
    }
    if (pthread_mutex_trylock(&s_grade_lock) != 0) return retry_preview(renderer, source);
    init_look_luts();

    const int use_user_lut = is_user_lut_id(look_id);
    const int want_es3 = renderer->is_es3;
    int lut_size = 0, lut_cols = 0, lut_rows = 0;
    float lut_dom_min[3] = {0.0f, 0.0f, 0.0f};
    float lut_dom_inv[3] = {1.0f, 1.0f, 1.0f};
    float lut_intensity = 1.0f;
    float pre_wb[3] = {1.0f, 1.0f, 1.0f};
    float tone_params[4] = {0.0f, 0.0f, 0.0f, 0.0f};
    float polish_params[4] = {0.0f, 0.0f, 0.0f, 0.0f};
    uint8_t* pending_atlas = NULL;
    uint16_t* pending_f16 = NULL;
    uint32_t lut_gen = 0;

    if (use_user_lut) {
        const UserLutSlot* slot = &s_user_luts[look_id - USER_LUT_BASE_ID];
        if (!slot->valid || (!slot->atlas_rgba && !slot->cube_rgba_f16)) {
            pthread_mutex_unlock(&s_grade_lock);
            return source;
        }
        lut_size = slot->size;
        lut_cols = slot->atlas_cols;
        lut_rows = slot->atlas_rows;
        lut_intensity = fminf(1.0f, fmaxf(0.0f, slot->intensity));
        polish_params[0] = fminf(1.0f, fmaxf(0.0f, slot->halation));
        polish_params[1] = fminf(1.0f, fmaxf(0.0f, slot->fade));
        polish_params[2] = fminf(1.0f, fmaxf(0.0f, slot->vignette));
        lut_gen = slot->generation;
        for (int c = 0; c < 3; c++) {
            lut_dom_min[c] = slot->domain_min[c];
            lut_dom_inv[c] = 1.0f / fmaxf(slot->domain_max[c] - slot->domain_min[c], 1e-5f);
        }
        compute_prelut_wb_gains(fminf(1.0f, fmaxf(-1.0f, s_viewfinder_tuning.warmth)),
                                fminf(1.0f, fmaxf(-1.0f, s_viewfinder_tuning.tint)),
                                &pre_wb[0], &pre_wb[1], &pre_wb[2]);
        tone_params[0] = fminf(1.0f, fmaxf(-1.0f, s_viewfinder_tuning.shadows));
        tone_params[1] = fminf(1.0f, fmaxf(-1.0f, s_viewfinder_tuning.highlights));
        tone_params[2] = fminf(1.0f, fmaxf(-1.0f, s_viewfinder_tuning.contrast));
        tone_params[3] = fminf(1.0f, fmaxf(-1.0f, s_viewfinder_tuning.vibrance));

        const int cache_miss = (renderer->lut_loaded_look_id != look_id || renderer->lut_loaded_gen != lut_gen);
        if (want_es3 && slot->cube_rgba_f16 && (cache_miss || !renderer->lut_texture_3d)) {
            size_t f16_bytes = (size_t)lut_size * (size_t)lut_size * (size_t)lut_size * 4u * sizeof(uint16_t);
            pending_f16 = (uint16_t*)malloc(f16_bytes);
            if (pending_f16) memcpy(pending_f16, slot->cube_rgba_f16, f16_bytes);
        }
        if (slot->atlas_rgba && ((!want_es3 || !renderer->lut_program_es3) && (cache_miss || !renderer->lut_texture))) {
            size_t atlas_bytes = (size_t)lut_cols * (size_t)lut_size * (size_t)lut_rows * (size_t)lut_size * 4u;
            pending_atlas = (uint8_t*)malloc(atlas_bytes);
            if (pending_atlas) memcpy(pending_atlas, slot->atlas_rgba, atlas_bytes);
        }
    } else {
        update_active_luts(look_id, s_viewfinder_tuning);
    }

    uint8_t curve[256][3];
    if (!use_user_lut) {
        for (int i = 0; i < 256; i++) {
            curve[i][0] = s_active_lut_y[i];
            curve[i][1] = s_tint_weight[i];
            curve[i][2] = s_sat_weight[i];
        }
    }
    const float saturation = s_active_saturation;
    const int monochrome = use_user_lut ? 0 : s_look_profiles[look_id].is_monochrome;
    const float u = monochrome ? 0.0f : s_active_shift_u / 255.0f;
    const float v = monochrome ? 0.0f : s_active_shift_v / 255.0f;
    pthread_mutex_unlock(&s_grade_lock);

    EGLDisplay previous_display = eglGetCurrentDisplay();
    EGLContext previous_context = eglGetCurrentContext();
    EGLSurface previous_draw = eglGetCurrentSurface(EGL_DRAW);
    EGLSurface previous_read = eglGetCurrentSurface(EGL_READ);
    EGLDisplay display = renderer->display;
    if (!eglMakeCurrent(display, renderer->surface, renderer->surface, renderer->context)) {
        free(pending_atlas);
        free(pending_f16);
        return retry_preview(renderer, source);
    }

    jobject graded = NULL;
    AHardwareBuffer* output = NULL;
    GLuint textures[3] = {0};
    GLuint framebuffer = 0;
    EGLImage input_image = EGL_NO_IMAGE, output_image = EGL_NO_IMAGE;
    GLuint active_program = 0;
    int using_es3_lut = 0;
    if (use_user_lut) {
        if (want_es3) {
            if (!renderer->lut_program_es3) {
                renderer->lut_program_es3 = create_user_lut_preview_program_es3();
            }
            if (renderer->lut_program_es3) {
                if (pending_f16) {
                    if (!renderer->lut_texture_3d) glGenTextures(1, &renderer->lut_texture_3d);
                    if (renderer->lut_texture_3d) {
                        glBindTexture(GL_TEXTURE_3D, renderer->lut_texture_3d);
                        glTexParameteri(GL_TEXTURE_3D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
                        glTexParameteri(GL_TEXTURE_3D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
                        glTexParameteri(GL_TEXTURE_3D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
                        glTexParameteri(GL_TEXTURE_3D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
                        glTexParameteri(GL_TEXTURE_3D, GL_TEXTURE_WRAP_R, GL_CLAMP_TO_EDGE);
                        glTexImage3D(GL_TEXTURE_3D, 0, GL_RGBA16F, lut_size, lut_size, lut_size, 0,
                                     GL_RGBA, GL_HALF_FLOAT, pending_f16);
                        renderer->lut_loaded_look_id = look_id;
                        renderer->lut_loaded_gen = lut_gen;
                        renderer->lut_size = lut_size;
                    }
                }
                if (renderer->lut_texture_3d) {
                    active_program = renderer->lut_program_es3;
                    using_es3_lut = 1;
                }
            }
        }
        if (!using_es3_lut) {
            if (!renderer->lut_program) renderer->lut_program = create_user_lut_preview_program();
            if (pending_atlas) {
                if (!renderer->lut_texture) glGenTextures(1, &renderer->lut_texture);
                if (renderer->lut_texture) {
                    glBindTexture(GL_TEXTURE_2D, renderer->lut_texture);
                    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
                    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
                    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
                    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
                    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, lut_cols * lut_size, lut_rows * lut_size, 0,
                                 GL_RGBA, GL_UNSIGNED_BYTE, pending_atlas);
                    renderer->lut_loaded_look_id = look_id;
                    renderer->lut_loaded_gen = lut_gen;
                    renderer->lut_size = lut_size;
                    renderer->lut_atlas_cols = lut_cols;
                    renderer->lut_atlas_rows = lut_rows;
                }
            }
            if (renderer->lut_texture) active_program = renderer->lut_program;
        }
    } else {
        if (!renderer->program) renderer->program = create_preview_program();
        active_program = renderer->program;
    }
    free(pending_atlas);
    pending_atlas = NULL;
    free(pending_f16);
    pending_f16 = NULL;
    if (!active_program) goto cleanup;

    const AHardwareBuffer_Desc output_desc = {
        .width = desc.width, .height = desc.height, .layers = 1,
        .format = AHARDWAREBUFFER_FORMAT_R8G8B8A8_UNORM,
        .usage = AHARDWAREBUFFER_USAGE_GPU_COLOR_OUTPUT | AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE |
                 AHARDWAREBUFFER_USAGE_COMPOSER_OVERLAY
    };
    if (AHardwareBuffer_allocate(&output_desc, &output) != 0) goto cleanup;
    input_image = import_preview_buffer(renderer, input);
    output_image = import_preview_buffer(renderer, output);
    if (input_image == EGL_NO_IMAGE || output_image == EGL_NO_IMAGE) goto cleanup;

    glGenTextures(use_user_lut ? 2 : 3, textures);
    glBindTexture(GL_TEXTURE_2D, textures[0]);
    renderer->image_target(GL_TEXTURE_2D, output_image);
    glGenFramebuffers(1, &framebuffer);
    glBindFramebuffer(GL_FRAMEBUFFER, framebuffer);
    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, textures[0], 0);
    if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE) goto cleanup;

    glUseProgram(active_program);
    glActiveTexture(GL_TEXTURE0);
    glBindTexture(GL_TEXTURE_EXTERNAL_OES, textures[1]);
    glTexParameteri(GL_TEXTURE_EXTERNAL_OES, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_EXTERNAL_OES, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_EXTERNAL_OES, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    renderer->image_target(GL_TEXTURE_EXTERNAL_OES, input_image);
    glUniform1i(glGetUniformLocation(active_program, "frame"), 0);

    if (use_user_lut) {
        if (using_es3_lut) {
            glActiveTexture(GL_TEXTURE1);
            glBindTexture(GL_TEXTURE_3D, renderer->lut_texture_3d);
            glUniform1i(glGetUniformLocation(active_program, "lut3d"), 1);
        } else {
            glActiveTexture(GL_TEXTURE1);
            glBindTexture(GL_TEXTURE_2D, renderer->lut_texture);
            glUniform1i(glGetUniformLocation(active_program, "lutAtlas"), 1);
            glUniform2f(glGetUniformLocation(active_program, "atlasGrid"),
                        (GLfloat)renderer->lut_atlas_cols, (GLfloat)renderer->lut_atlas_rows);
            glUniform2f(glGetUniformLocation(active_program, "atlasInvDim"),
                        1.0f / (GLfloat)(renderer->lut_atlas_cols * renderer->lut_size),
                        1.0f / (GLfloat)(renderer->lut_atlas_rows * renderer->lut_size));
        }
        glUniform1f(glGetUniformLocation(active_program, "lutSize"), (GLfloat)renderer->lut_size);
        glUniform3f(glGetUniformLocation(active_program, "domMin"),
                    lut_dom_min[0], lut_dom_min[1], lut_dom_min[2]);
        glUniform3f(glGetUniformLocation(active_program, "domInvRange"),
                    lut_dom_inv[0], lut_dom_inv[1], lut_dom_inv[2]);
        glUniform1f(glGetUniformLocation(active_program, "lutIntensity"), lut_intensity);
        glUniform3f(glGetUniformLocation(active_program, "preWB"), pre_wb[0], pre_wb[1], pre_wb[2]);
        glUniform4f(glGetUniformLocation(active_program, "toneParams"),
                    tone_params[0], tone_params[1], tone_params[2], tone_params[3]);
        glUniform4f(glGetUniformLocation(active_program, "polishParams"),
                    polish_params[0], polish_params[1], polish_params[2], polish_params[3]);
        const float max_dim = (float)(desc.width > desc.height ? desc.width : desc.height);
        glUniform2f(glGetUniformLocation(active_program, "frameInvDim"),
                    1.0f / fmaxf((float)desc.width, 1.0f),
                    1.0f / fmaxf((float)desc.height, 1.0f));
        glUniform2f(glGetUniformLocation(active_program, "normScale"),
                    (float)desc.width / fmaxf(max_dim, 1.0f),
                    (float)desc.height / fmaxf(max_dim, 1.0f));
        glUniform1i(glGetUniformLocation(active_program, "isP3"), is_p3);
    } else {
        glActiveTexture(GL_TEXTURE1);
        glBindTexture(GL_TEXTURE_2D, textures[2]);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGB, 256, 1, 0, GL_RGB, GL_UNSIGNED_BYTE, curve);
        glUniform1i(glGetUniformLocation(active_program, "curve"), 1);
        glUniform1f(glGetUniformLocation(active_program, "saturation"), saturation);
        glUniform3f(glGetUniformLocation(active_program, "tint"),
                    1.402f * v, -0.344136f * u - 0.714136f * v, 1.772f * u);
    }
    if (glGetError() != GL_NO_ERROR) goto cleanup;

    static const GLfloat quad[] = {-1.0f, -1.0f, 1.0f, -1.0f, -1.0f, 1.0f, 1.0f, 1.0f};
    glViewport(0, 0, desc.width, desc.height);
    glEnableVertexAttribArray(0);
    glVertexAttribPointer(0, 2, GL_FLOAT, GL_FALSE, 0, quad);
    glDrawArrays(GL_TRIANGLE_STRIP, 0, 4);
    if (glGetError() != GL_NO_ERROR) goto cleanup;

    // The display hook can only submit a completed image. Leave the previous
    // frame on screen if the GPU copy misses this frame's deadline.
    EGLSync fence = eglCreateSync(display, EGL_SYNC_FENCE, NULL);
    if (fence != EGL_NO_SYNC) {
        EGLint ready = eglClientWaitSync(display, fence, EGL_SYNC_FLUSH_COMMANDS_BIT, 8000000);
        eglDestroySync(display, fence);
        if (ready == EGL_CONDITION_SATISFIED) graded = AHardwareBuffer_toHardwareBuffer(env, output);
    }

cleanup:
    glBindFramebuffer(GL_FRAMEBUFFER, 0);
    glDeleteFramebuffers(1, &framebuffer);
    glActiveTexture(GL_TEXTURE0);
    glDeleteTextures(3, textures);
    if (input_image != EGL_NO_IMAGE) eglDestroyImage(display, input_image);
    if (output_image != EGL_NO_IMAGE) eglDestroyImage(display, output_image);
    if (output) AHardwareBuffer_release(output);
    eglMakeCurrent(previous_context == EGL_NO_CONTEXT ? display : previous_display,
                   previous_draw, previous_read, previous_context);
    if (!graded) return retry_preview(renderer, source);
    renderer->retry_started_ms = 0;
    return graded;
}

// 128-bit dual-burst NEON SIMD vector grading for Y plane (Luma) - Bit-exact 256-entry Photographic LUT
static inline void neon_grade_y(uint8_t* y_data, uint32_t width, uint32_t height, uint32_t stride,
                                const uint8_t lut[256]) {
    uint8x16x4_t tab0 = vld1q_u8_x4(lut + 0);
    uint8x16x4_t tab1 = vld1q_u8_x4(lut + 64);
    uint8x16x4_t tab2 = vld1q_u8_x4(lut + 128);
    uint8x16x4_t tab3 = vld1q_u8_x4(lut + 192);
    uint8x16_t v64 = vdupq_n_u8(64);
    uint8x16_t v128 = vdupq_n_u8(128);
    uint8x16_t v192 = vdupq_n_u8(192);

    for (uint32_t y = 0; y < height; y++) {
        uint8_t* row = y_data + y * stride;
        uint32_t x = 0;

        // 32 bytes per iteration (Dual 128-bit vector burst)
        for (; x + 32 <= width; x += 32) {
            uint8x16_t vy0 = vld1q_u8(row + x);
            uint8x16_t vy1 = vld1q_u8(row + x + 16);

            uint8x16_t r0_0 = vqtbl4q_u8(tab0, vy0);
            uint8x16_t r0_1 = vqtbl4q_u8(tab1, vsubq_u8(vy0, v64));
            uint8x16_t r0_2 = vqtbl4q_u8(tab2, vsubq_u8(vy0, v128));
            uint8x16_t r0_3 = vqtbl4q_u8(tab3, vsubq_u8(vy0, v192));
            uint8x16_t out0 = vorrq_u8(vorrq_u8(r0_0, r0_1), vorrq_u8(r0_2, r0_3));

            uint8x16_t r1_0 = vqtbl4q_u8(tab0, vy1);
            uint8x16_t r1_1 = vqtbl4q_u8(tab1, vsubq_u8(vy1, v64));
            uint8x16_t r1_2 = vqtbl4q_u8(tab2, vsubq_u8(vy1, v128));
            uint8x16_t r1_3 = vqtbl4q_u8(tab3, vsubq_u8(vy1, v192));
            uint8x16_t out1 = vorrq_u8(vorrq_u8(r1_0, r1_1), vorrq_u8(r1_2, r1_3));

            vst1q_u8(row + x, out0);
            vst1q_u8(row + x + 16, out1);
        }

        for (; x + 16 <= width; x += 16) {
            uint8x16_t vy = vld1q_u8(row + x);
            uint8x16_t r0 = vqtbl4q_u8(tab0, vy);
            uint8x16_t r1 = vqtbl4q_u8(tab1, vsubq_u8(vy, v64));
            uint8x16_t r2 = vqtbl4q_u8(tab2, vsubq_u8(vy, v128));
            uint8x16_t r3 = vqtbl4q_u8(tab3, vsubq_u8(vy, v192));
            uint8x16_t out = vorrq_u8(vorrq_u8(r0, r1), vorrq_u8(r2, r3));
            vst1q_u8(row + x, out);
        }

        for (; x < width; x++) {
            row[x] = lut[row[x]];
        }
    }
}

// 128-bit dual-burst NEON SIMD vector grading for NV12/NV21 UV plane (Chroma)
static inline void neon_grade_uv_nv12(uint8_t* uv_data, uint32_t width, uint32_t uv_h, uint32_t stride,
                                      int16_t scale_q8, int16_t shift_even, int16_t shift_odd) {
    if (scale_q8 == 0 && shift_even == 0 && shift_odd == 0) {
        for (uint32_t y = 0; y < uv_h; y++) {
            memset(uv_data + y * stride, 128, width);
        }
        return;
    }
    if (scale_q8 == 256 && shift_even == 0 && shift_odd == 0) return;

    int16x4_t v_scale = vdup_n_s16(scale_q8);
    int16x8_t v_128 = vdupq_n_s16(128);
    int16_t shifts[8] = { shift_even, shift_odd, shift_even, shift_odd, shift_even, shift_odd, shift_even, shift_odd };
    int16x8_t v_shifts = vld1q_s16(shifts);
    int16x4_t v_shift_lo = vget_low_s16(v_shifts);
    int16x4_t v_shift_hi = vget_high_s16(v_shifts);

    for (uint32_t y = 0; y < uv_h; y++) {
        uint8_t* row = uv_data + y * stride;
        uint32_t x = 0;

        // 32 bytes per iteration (Dual 128-bit vector burst = 16 UV pairs)
        for (; x + 32 <= width; x += 32) {
            uint8x16_t v0 = vld1q_u8(row + x);
            uint8x16_t v1 = vld1q_u8(row + x + 16);

            int16x8_t w0_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(v0))), v_128);
            int16x8_t w0_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(v0))), v_128);
            int16x8_t w1_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(v1))), v_128);
            int16x8_t w1_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(v1))), v_128);

            // w0_lo
            int32x4_t p0_lo0 = vmull_s16(vget_low_s16(w0_lo), v_scale);
            int32x4_t p0_lo1 = vmull_s16(vget_high_s16(w0_lo), v_scale);
            int32x4_t s0_lo0 = vaddw_s16(vshrq_n_s32(p0_lo0, 8), v_shift_lo);
            int32x4_t s0_lo1 = vaddw_s16(vshrq_n_s32(p0_lo1, 8), v_shift_hi);
            int16x8_t r0_lo = vaddq_s16(vcombine_s16(vqmovn_s32(s0_lo0), vqmovn_s32(s0_lo1)), v_128);

            // w0_hi
            int32x4_t p0_hi0 = vmull_s16(vget_low_s16(w0_hi), v_scale);
            int32x4_t p0_hi1 = vmull_s16(vget_high_s16(w0_hi), v_scale);
            int32x4_t s0_hi0 = vaddw_s16(vshrq_n_s32(p0_hi0, 8), v_shift_lo);
            int32x4_t s0_hi1 = vaddw_s16(vshrq_n_s32(p0_hi1, 8), v_shift_hi);
            int16x8_t r0_hi = vaddq_s16(vcombine_s16(vqmovn_s32(s0_hi0), vqmovn_s32(s0_hi1)), v_128);

            // w1_lo
            int32x4_t p1_lo0 = vmull_s16(vget_low_s16(w1_lo), v_scale);
            int32x4_t p1_lo1 = vmull_s16(vget_high_s16(w1_lo), v_scale);
            int32x4_t s1_lo0 = vaddw_s16(vshrq_n_s32(p1_lo0, 8), v_shift_lo);
            int32x4_t s1_lo1 = vaddw_s16(vshrq_n_s32(p1_lo1, 8), v_shift_hi);
            int16x8_t r1_lo = vaddq_s16(vcombine_s16(vqmovn_s32(s1_lo0), vqmovn_s32(s1_lo1)), v_128);

            // w1_hi
            int32x4_t p1_hi0 = vmull_s16(vget_low_s16(w1_hi), v_scale);
            int32x4_t p1_hi1 = vmull_s16(vget_high_s16(w1_hi), v_scale);
            int32x4_t s1_hi0 = vaddw_s16(vshrq_n_s32(p1_hi0, 8), v_shift_lo);
            int32x4_t s1_hi1 = vaddw_s16(vshrq_n_s32(p1_hi1, 8), v_shift_hi);
            int16x8_t r1_hi = vaddq_s16(vcombine_s16(vqmovn_s32(s1_hi0), vqmovn_s32(s1_hi1)), v_128);

            vst1q_u8(row + x, vcombine_u8(vqmovun_s16(r0_lo), vqmovun_s16(r0_hi)));
            vst1q_u8(row + x + 16, vcombine_u8(vqmovun_s16(r1_lo), vqmovun_s16(r1_hi)));
        }

        for (; x + 16 <= width; x += 16) {
            uint8x16_t v = vld1q_u8(row + x);
            int16x8_t w_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(v))), v_128);
            int16x8_t w_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(v))), v_128);

            int32x4_t p0 = vmull_s16(vget_low_s16(w_lo), v_scale);
            int32x4_t p1 = vmull_s16(vget_high_s16(w_lo), v_scale);
            int32x4_t s0 = vaddw_s16(vshrq_n_s32(p0, 8), v_shift_lo);
            int32x4_t s1 = vaddw_s16(vshrq_n_s32(p1, 8), v_shift_hi);
            int16x8_t r_lo = vaddq_s16(vcombine_s16(vqmovn_s32(s0), vqmovn_s32(s1)), v_128);

            int32x4_t p2 = vmull_s16(vget_low_s16(w_hi), v_scale);
            int32x4_t p3 = vmull_s16(vget_high_s16(w_hi), v_scale);
            int32x4_t s2 = vaddw_s16(vshrq_n_s32(p2, 8), v_shift_lo);
            int32x4_t s3 = vaddw_s16(vshrq_n_s32(p3, 8), v_shift_hi);
            int16x8_t r_hi = vaddq_s16(vcombine_s16(vqmovn_s32(s2), vqmovn_s32(s3)), v_128);

            vst1q_u8(row + x, vcombine_u8(vqmovun_s16(r_lo), vqmovun_s16(r_hi)));
        }

        for (; x < width; x += 2) {
            int u = ((int)row[x] - 128) * (int)scale_q8 / 256 + (int)shift_even + 128;
            int v = ((int)row[x+1] - 128) * (int)scale_q8 / 256 + (int)shift_odd + 128;
            row[x] = clamp_u8(u);
            row[x+1] = clamp_u8(v);
        }
    }
}

// Apply the capture tone curve, saturation, and luminance-weighted color
// shifts to the RGB or RGBA raster. JPEG finishing handles edges and grain.
typedef struct {
    uint8_t luma[256];
    uint8_t tint_weight[256];
    uint8_t saturation_weight[256];
    int roll_off_active;
} CaptureGrade;

static inline void lut_grade_raster(uint8_t* data, uint32_t width, uint32_t height, uint32_t channels, uint32_t stride,
                                    float sat, float shift_u, float shift_v, int is_monochrome,
                                    const CaptureGrade* grade) {
    int s_q8 = (int)roundf(sat * 256.0f);
    int s_r = (int)roundf(shift_v * 1.402f);
    int s_g = (int)roundf(-0.344136f * shift_u - 0.714136f * shift_v);
    int s_b = (int)roundf(shift_u * 1.772f);

    if (!is_monochrome && s_q8 == 256 && shift_u == 0.0f && shift_v == 0.0f && !grade->roll_off_active) {
        return;
    }

    uint8x16x4_t ro0 = vld1q_u8_x4(grade->luma + 0);
    uint8x16x4_t ro1 = vld1q_u8_x4(grade->luma + 64);
    uint8x16x4_t ro2 = vld1q_u8_x4(grade->luma + 128);
    uint8x16x4_t ro3 = vld1q_u8_x4(grade->luma + 192);

    uint8x16x4_t tw0 = vld1q_u8_x4(grade->tint_weight + 0);
    uint8x16x4_t tw1 = vld1q_u8_x4(grade->tint_weight + 64);
    uint8x16x4_t tw2 = vld1q_u8_x4(grade->tint_weight + 128);
    uint8x16x4_t tw3 = vld1q_u8_x4(grade->tint_weight + 192);
    uint8x16x4_t sw0 = vld1q_u8_x4(grade->saturation_weight + 0);
    uint8x16x4_t sw1 = vld1q_u8_x4(grade->saturation_weight + 64);
    uint8x16x4_t sw2 = vld1q_u8_x4(grade->saturation_weight + 128);
    uint8x16x4_t sw3 = vld1q_u8_x4(grade->saturation_weight + 192);
    uint8x16_t v64 = vdupq_n_u8(64);
    uint8x16_t v128 = vdupq_n_u8(128);
    uint8x16_t v192 = vdupq_n_u8(192);

    int16x8_t v_sq8_base = vdupq_n_s16((int16_t)s_q8);

    for (uint32_t y = 0; y < height; y++) {
        uint8_t* row = data + y * stride;
        uint32_t x = 0;

        if (is_monochrome) {
            if (channels == 3) {
                for (; x + 16 <= width; x += 16) {
                    uint8x16x3_t pix = vld3q_u8(row + x * 3);
                    uint16x8_t luma_lo16 = vmull_u8(vget_low_u8(pix.val[0]), vdup_n_u8(77));
                    luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(pix.val[1]), vdup_n_u8(150));
                    luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(pix.val[2]), vdup_n_u8(29));
                    uint8x8_t y_lo = vshrn_n_u16(luma_lo16, 8);

                    uint16x8_t luma_hi16 = vmull_u8(vget_high_u8(pix.val[0]), vdup_n_u8(77));
                    luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(pix.val[1]), vdup_n_u8(150));
                    luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(pix.val[2]), vdup_n_u8(29));
                    uint8x8_t y_hi = vshrn_n_u16(luma_hi16, 8);
                    uint8x16_t y16 = vcombine_u8(y_lo, y_hi);

                    if (grade->roll_off_active) {
                        uint8x16_t ro_r0 = vqtbl4q_u8(ro0, y16);
                        uint8x16_t ro_r1 = vqtbl4q_u8(ro1, vsubq_u8(y16, v64));
                        uint8x16_t ro_r2 = vqtbl4q_u8(ro2, vsubq_u8(y16, v128));
                        uint8x16_t ro_r3 = vqtbl4q_u8(ro3, vsubq_u8(y16, v192));
                        y16 = vorrq_u8(vorrq_u8(ro_r0, ro_r1), vorrq_u8(ro_r2, ro_r3));
                    }

                    pix.val[0] = y16;
                    pix.val[1] = y16;
                    pix.val[2] = y16;
                    vst3q_u8(row + x * 3, pix);
                }
            } else {
                for (; x + 16 <= width; x += 16) {
                    uint8x16x4_t pix = vld4q_u8(row + x * 4);
                    uint16x8_t luma_lo16 = vmull_u8(vget_low_u8(pix.val[0]), vdup_n_u8(77));
                    luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(pix.val[1]), vdup_n_u8(150));
                    luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(pix.val[2]), vdup_n_u8(29));
                    uint8x8_t y_lo = vshrn_n_u16(luma_lo16, 8);

                    uint16x8_t luma_hi16 = vmull_u8(vget_high_u8(pix.val[0]), vdup_n_u8(77));
                    luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(pix.val[1]), vdup_n_u8(150));
                    luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(pix.val[2]), vdup_n_u8(29));
                    uint8x8_t y_hi = vshrn_n_u16(luma_hi16, 8);
                    uint8x16_t y16 = vcombine_u8(y_lo, y_hi);

                    if (grade->roll_off_active) {
                        uint8x16_t ro_r0 = vqtbl4q_u8(ro0, y16);
                        uint8x16_t ro_r1 = vqtbl4q_u8(ro1, vsubq_u8(y16, v64));
                        uint8x16_t ro_r2 = vqtbl4q_u8(ro2, vsubq_u8(y16, v128));
                        uint8x16_t ro_r3 = vqtbl4q_u8(ro3, vsubq_u8(y16, v192));
                        y16 = vorrq_u8(vorrq_u8(ro_r0, ro_r1), vorrq_u8(ro_r2, ro_r3));
                    }

                    pix.val[0] = y16;
                    pix.val[1] = y16;
                    pix.val[2] = y16;
                    vst4q_u8(row + x * 4, pix);
                }
            }
            for (; x < width; x++) {
                uint8_t* pix = row + x * channels;
                uint8_t gray = (uint8_t)((pix[0]*77 + pix[1]*150 + pix[2]*29) >> 8);
                if (grade->roll_off_active) gray = grade->luma[gray];
                pix[0] = gray; pix[1] = gray; pix[2] = gray;
            }
        } else {
            // Full Color Grading (Vibrance, Melanin Skin Protection, Split-Toning)
            for (; x + 16 <= width; x += 16) {
                uint8x16_t r, g, b;
                uint8x16_t a = vdupq_n_u8(255);
                if (channels == 3) {
                    uint8x16x3_t p3 = vld3q_u8(row + x * 3);
                    r = p3.val[0]; g = p3.val[1]; b = p3.val[2];
                } else {
                    uint8x16x4_t p4 = vld4q_u8(row + x * 4);
                    r = p4.val[0]; g = p4.val[1]; b = p4.val[2]; a = p4.val[3];
                }

                // 1. Compute Luma for 16 pixels: Y = (77*R + 150*G + 29*B) >> 8
                uint16x8_t luma_lo16 = vmull_u8(vget_low_u8(r), vdup_n_u8(77));
                luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(g), vdup_n_u8(150));
                luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(b), vdup_n_u8(29));
                uint8x8_t y_lo = vshrn_n_u16(luma_lo16, 8);

                uint16x8_t luma_hi16 = vmull_u8(vget_high_u8(r), vdup_n_u8(77));
                luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(g), vdup_n_u8(150));
                luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(b), vdup_n_u8(29));
                uint8x8_t y_hi = vshrn_n_u16(luma_hi16, 8);
                uint8x16_t y16 = vcombine_u8(y_lo, y_hi);

                // 2. Highlight-Adaptive Saturation Scaling (filmic soft-knee desaturation in highlights)
                int16x8_t eff_sq8_lo = v_sq8_base;
                int16x8_t eff_sq8_hi = v_sq8_base;
                if (s_q8 > 256) {
                    uint8x16_t sw_r0 = vqtbl4q_u8(sw0, y16);
                    uint8x16_t sw_r1 = vqtbl4q_u8(sw1, vsubq_u8(y16, v64));
                    uint8x16_t sw_r2 = vqtbl4q_u8(sw2, vsubq_u8(y16, v128));
                    uint8x16_t sw_r3 = vqtbl4q_u8(sw3, vsubq_u8(y16, v192));
                    uint8x16_t sw16 = vorrq_u8(vorrq_u8(sw_r0, sw_r1), vorrq_u8(sw_r2, sw_r3));

                    int16_t delta_sat = (int16_t)(s_q8 - 256);
                    int16x8_t sw_lo = vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(sw16)));
                    int16x8_t sw_hi = vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(sw16)));

                    int32x4_t d_lo0 = vmull_n_s16(vget_low_s16(sw_lo), delta_sat);
                    int32x4_t d_lo1 = vmull_n_s16(vget_high_s16(sw_lo), delta_sat);
                    int16x8_t boost_lo = vcombine_s16(vshrn_n_s32(d_lo0, 8), vshrn_n_s32(d_lo1, 8));

                    int32x4_t d_hi0 = vmull_n_s16(vget_low_s16(sw_hi), delta_sat);
                    int32x4_t d_hi1 = vmull_n_s16(vget_high_s16(sw_hi), delta_sat);
                    int16x8_t boost_hi = vcombine_s16(vshrn_n_s32(d_hi0, 8), vshrn_n_s32(d_hi1, 8));

                    eff_sq8_lo = vaddq_s16(vdupq_n_s16(256), boost_lo);
                    eff_sq8_hi = vaddq_s16(vdupq_n_s16(256), boost_hi);
                }

                // 3. Lookup luminance-weighted split-toning tint weights
                uint8x16_t tw_r0 = vqtbl4q_u8(tw0, y16);
                uint8x16_t tw_r1 = vqtbl4q_u8(tw1, vsubq_u8(y16, v64));
                uint8x16_t tw_r2 = vqtbl4q_u8(tw2, vsubq_u8(y16, v128));
                uint8x16_t tw_r3 = vqtbl4q_u8(tw3, vsubq_u8(y16, v192));
                uint8x16_t tw16 = vorrq_u8(vorrq_u8(tw_r0, tw_r1), vorrq_u8(tw_r2, tw_r3));

                int16x8_t tw_lo = vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(tw16)));
                int16x8_t tw_hi = vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(tw16)));

                int32x4_t tint_r_lo0 = vmull_n_s16(vget_low_s16(tw_lo), (int16_t)s_r);
                int32x4_t tint_r_lo1 = vmull_n_s16(vget_high_s16(tw_lo), (int16_t)s_r);
                int16x8_t tint_r_lo = vcombine_s16(vshrn_n_s32(tint_r_lo0, 8), vshrn_n_s32(tint_r_lo1, 8));

                int32x4_t tint_r_hi0 = vmull_n_s16(vget_low_s16(tw_hi), (int16_t)s_r);
                int32x4_t tint_r_hi1 = vmull_n_s16(vget_high_s16(tw_hi), (int16_t)s_r);
                int16x8_t tint_r_hi = vcombine_s16(vshrn_n_s32(tint_r_hi0, 8), vshrn_n_s32(tint_r_hi1, 8));

                int32x4_t tint_g_lo0 = vmull_n_s16(vget_low_s16(tw_lo), (int16_t)s_g);
                int32x4_t tint_g_lo1 = vmull_n_s16(vget_high_s16(tw_lo), (int16_t)s_g);
                int16x8_t tint_g_lo = vcombine_s16(vshrn_n_s32(tint_g_lo0, 8), vshrn_n_s32(tint_g_lo1, 8));

                int32x4_t tint_g_hi0 = vmull_n_s16(vget_low_s16(tw_hi), (int16_t)s_g);
                int32x4_t tint_g_hi1 = vmull_n_s16(vget_high_s16(tw_hi), (int16_t)s_g);
                int16x8_t tint_g_hi = vcombine_s16(vshrn_n_s32(tint_g_hi0, 8), vshrn_n_s32(tint_g_hi1, 8));

                int32x4_t tint_b_lo0 = vmull_n_s16(vget_low_s16(tw_lo), (int16_t)s_b);
                int32x4_t tint_b_lo1 = vmull_n_s16(vget_high_s16(tw_lo), (int16_t)s_b);
                int16x8_t tint_b_lo = vcombine_s16(vshrn_n_s32(tint_b_lo0, 8), vshrn_n_s32(tint_b_lo1, 8));

                int32x4_t tint_b_hi0 = vmull_n_s16(vget_low_s16(tw_hi), (int16_t)s_b);
                int32x4_t tint_b_hi1 = vmull_n_s16(vget_high_s16(tw_hi), (int16_t)s_b);
                int16x8_t tint_b_hi = vcombine_s16(vshrn_n_s32(tint_b_hi0, 8), vshrn_n_s32(tint_b_hi1, 8));

                int16x8_t y_lo_16 = vreinterpretq_s16_u16(vmovl_u8(y_lo));
                int16x8_t y_hi_16 = vreinterpretq_s16_u16(vmovl_u8(y_hi));

                uint8x16_t y_target16 = y16;
                if (grade->roll_off_active) {
                    uint8x16_t ro_r0 = vqtbl4q_u8(ro0, y16);
                    uint8x16_t ro_r1 = vqtbl4q_u8(ro1, vsubq_u8(y16, v64));
                    uint8x16_t ro_r2 = vqtbl4q_u8(ro2, vsubq_u8(y16, v128));
                    uint8x16_t ro_r3 = vqtbl4q_u8(ro3, vsubq_u8(y16, v192));
                    y_target16 = vorrq_u8(vorrq_u8(ro_r0, ro_r1), vorrq_u8(ro_r2, ro_r3));
                }

                int16x8_t y_target_lo_16 = vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(y_target16)));
                int16x8_t y_target_hi_16 = vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(y_target16)));

                // 4. Red widening saturation + tint (32-bit math prevents 16-bit signed overflow artifacts)
                int16x8_t r_diff_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(r))), y_lo_16);
                int16x8_t r_diff_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(r))), y_hi_16);

                int32x4_t r_p_lo0 = vmull_s16(vget_low_s16(r_diff_lo), vget_low_s16(eff_sq8_lo));
                int32x4_t r_p_lo1 = vmull_s16(vget_high_s16(r_diff_lo), vget_high_s16(eff_sq8_lo));
                int16x8_t r_delta_lo = vcombine_s16(vshrn_n_s32(r_p_lo0, 8), vshrn_n_s32(r_p_lo1, 8));
                int16x8_t r_out_lo = vaddq_s16(vaddq_s16(y_target_lo_16, r_delta_lo), tint_r_lo);

                int32x4_t r_p_hi0 = vmull_s16(vget_low_s16(r_diff_hi), vget_low_s16(eff_sq8_hi));
                int32x4_t r_p_hi1 = vmull_s16(vget_high_s16(r_diff_hi), vget_high_s16(eff_sq8_hi));
                int16x8_t r_delta_hi = vcombine_s16(vshrn_n_s32(r_p_hi0, 8), vshrn_n_s32(r_p_hi1, 8));
                int16x8_t r_out_hi = vaddq_s16(vaddq_s16(y_target_hi_16, r_delta_hi), tint_r_hi);

                uint8x16_t r_final = vcombine_u8(vqmovun_s16(r_out_lo), vqmovun_s16(r_out_hi));

                // 5. Green widening saturation + tint
                int16x8_t g_diff_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(g))), y_lo_16);
                int16x8_t g_diff_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(g))), y_hi_16);

                int32x4_t g_p_lo0 = vmull_s16(vget_low_s16(g_diff_lo), vget_low_s16(eff_sq8_lo));
                int32x4_t g_p_lo1 = vmull_s16(vget_high_s16(g_diff_lo), vget_high_s16(eff_sq8_lo));
                int16x8_t g_delta_lo = vcombine_s16(vshrn_n_s32(g_p_lo0, 8), vshrn_n_s32(g_p_lo1, 8));
                int16x8_t g_out_lo = vaddq_s16(vaddq_s16(y_target_lo_16, g_delta_lo), tint_g_lo);

                int32x4_t g_p_hi0 = vmull_s16(vget_low_s16(g_diff_hi), vget_low_s16(eff_sq8_hi));
                int32x4_t g_p_hi1 = vmull_s16(vget_high_s16(g_diff_hi), vget_high_s16(eff_sq8_hi));
                int16x8_t g_delta_hi = vcombine_s16(vshrn_n_s32(g_p_hi0, 8), vshrn_n_s32(g_p_hi1, 8));
                int16x8_t g_out_hi = vaddq_s16(vaddq_s16(y_target_hi_16, g_delta_hi), tint_g_hi);

                uint8x16_t g_final = vcombine_u8(vqmovun_s16(g_out_lo), vqmovun_s16(g_out_hi));

                // 6. Blue widening saturation + tint
                int16x8_t b_diff_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(b))), y_lo_16);
                int16x8_t b_diff_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(b))), y_hi_16);

                int32x4_t b_p_lo0 = vmull_s16(vget_low_s16(b_diff_lo), vget_low_s16(eff_sq8_lo));
                int32x4_t b_p_lo1 = vmull_s16(vget_high_s16(b_diff_lo), vget_high_s16(eff_sq8_lo));
                int16x8_t b_delta_lo = vcombine_s16(vshrn_n_s32(b_p_lo0, 8), vshrn_n_s32(b_p_lo1, 8));
                int16x8_t b_out_lo = vaddq_s16(vaddq_s16(y_target_lo_16, b_delta_lo), tint_b_lo);

                int32x4_t b_p_hi0 = vmull_s16(vget_low_s16(b_diff_hi), vget_low_s16(eff_sq8_hi));
                int32x4_t b_p_hi1 = vmull_s16(vget_high_s16(b_diff_hi), vget_high_s16(eff_sq8_hi));
                int16x8_t b_delta_hi = vcombine_s16(vshrn_n_s32(b_p_hi0, 8), vshrn_n_s32(b_p_hi1, 8));
                int16x8_t b_out_hi = vaddq_s16(vaddq_s16(y_target_hi_16, b_delta_hi), tint_b_hi);

                uint8x16_t b_final = vcombine_u8(vqmovun_s16(b_out_lo), vqmovun_s16(b_out_hi));

                if (channels == 3) {
                    uint8x16x3_t out3;
                    out3.val[0] = r_final; out3.val[1] = g_final; out3.val[2] = b_final;
                    vst3q_u8(row + x * 3, out3);
                } else {
                    uint8x16x4_t out4;
                    out4.val[0] = r_final; out4.val[1] = g_final; out4.val[2] = b_final; out4.val[3] = a;
                    vst4q_u8(row + x * 4, out4);
                }
            }

            for (; x < width; x++) {
                uint8_t* pix = row + x * channels;
                int r = pix[0], g = pix[1], b = pix[2];
                int luma = (r * 77 + g * 150 + b * 29) >> 8;
                int luma_target = grade->roll_off_active ? grade->luma[luma] : luma;
                int eff_sq8 = s_q8;
                if (luma > 215 && eff_sq8 > 256) {
                    int hw = 255 - luma; // 40..0
                    eff_sq8 = 256 + (((s_q8 - 256) * hw * 6) >> 8);
                }
                int r_sat = luma_target + (((r - luma) * eff_sq8) >> 8);
                int g_sat = luma_target + (((g - luma) * eff_sq8) >> 8);
                int b_sat = luma_target + (((b - luma) * eff_sq8) >> 8);
                int tw = grade->tint_weight[luma];
                pix[0] = clamp_u8(r_sat + ((s_r * tw) >> 8));
                pix[1] = clamp_u8(g_sat + ((s_g * tw) >> 8));
                pix[2] = clamp_u8(b_sat + ((s_b * tw) >> 8));
            }
        }
    }
}

// 128-bit ARM64 NEON vector grading for RGBA viewfinder buffers (Format AHARDWAREBUFFER_FORMAT_R8G8B8A8_UNORM)
// Provides bit-exact Tone Mapping (vqtbl4q_u8) + Chroma Grading (Vibrance, Warmth, Tint) with zero stack spills
static inline void neon_grade_rgba(uint8_t* data, uint32_t width, uint32_t height, uint32_t stride,
                                   const uint8_t lut[256], int16_t scale_uv, int16_t shift_u, int16_t shift_v,
                                   int is_monochrome) {
    uint8x16x4_t tab0 = vld1q_u8_x4(lut + 0);
    uint8x16x4_t tab1 = vld1q_u8_x4(lut + 64);
    uint8x16x4_t tab2 = vld1q_u8_x4(lut + 128);
    uint8x16x4_t tab3 = vld1q_u8_x4(lut + 192);
    uint8x16_t v64 = vdupq_n_u8(64);
    uint8x16_t v128 = vdupq_n_u8(128);
    uint8x16_t v192 = vdupq_n_u8(192);

    if (is_monochrome) {
        for (uint32_t y = 0; y < height; y++) {
            uint8_t* row = data + y * stride;
            uint32_t x = 0;
            for (; x + 16 <= width; x += 16) {
                uint8x16x4_t rgba = vld4q_u8(row + x * 4);

                uint16x8_t luma_lo16 = vmull_u8(vget_low_u8(rgba.val[0]), vdup_n_u8(77));
                luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(rgba.val[1]), vdup_n_u8(150));
                luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(rgba.val[2]), vdup_n_u8(29));
                uint8x8_t y_lo = vshrn_n_u16(luma_lo16, 8);

                uint16x8_t luma_hi16 = vmull_u8(vget_high_u8(rgba.val[0]), vdup_n_u8(77));
                luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(rgba.val[1]), vdup_n_u8(150));
                luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(rgba.val[2]), vdup_n_u8(29));
                uint8x8_t y_hi = vshrn_n_u16(luma_hi16, 8);
                uint8x16_t y16 = vcombine_u8(y_lo, y_hi);

                uint8x16_t y0 = vqtbl4q_u8(tab0, y16);
                uint8x16_t y1 = vqtbl4q_u8(tab1, vsubq_u8(y16, v64));
                uint8x16_t y2 = vqtbl4q_u8(tab2, vsubq_u8(y16, v128));
                uint8x16_t y3 = vqtbl4q_u8(tab3, vsubq_u8(y16, v192));
                uint8x16_t y_out = vorrq_u8(vorrq_u8(y0, y1), vorrq_u8(y2, y3));

                rgba.val[0] = y_out;
                rgba.val[1] = y_out;
                rgba.val[2] = y_out;
                vst4q_u8(row + x * 4, rgba);
            }
            for (; x < width; x++) {
                uint8_t* pix = row + x * 4;
                uint8_t gray = (uint8_t)((pix[0]*77 + pix[1]*150 + pix[2]*29) >> 8);
                uint8_t out = lut[gray];
                pix[0] = out; pix[1] = out; pix[2] = out;
            }
        }
        return;
    }

    int s_r = (int)roundf((float)shift_v * 1.402f);
    int s_g = (int)roundf(-0.344136f * (float)shift_u - 0.714136f * (float)shift_v);
    int s_b = (int)roundf((float)shift_u * 1.772f);
    int apply_chroma = (scale_uv != 256 || shift_u != 0 || shift_v != 0);

    int16x8_t v_sr = vdupq_n_s16((int16_t)s_r);
    int16x8_t v_sg = vdupq_n_s16((int16_t)s_g);
    int16x8_t v_sb = vdupq_n_s16((int16_t)s_b);

    // Two-Phase L1 Cache-Resident Row Processing:
    // Phase 1 (Tone Curve Mapping): Uses tab0..tab3 (16 regs) without Chroma math registers. ZERO stack spills.
    // Phase 2 (Chroma Grading): Uses Chroma math (scale, shift, tint) without tab0..tab3. ZERO stack spills.
    // Operating row-by-row guarantees Phase 2 hits 100% L1 cache (stride ~4-8KB << 64KB L1 cache).
    for (uint32_t y = 0; y < height; y++) {
        uint8_t* row = data + y * stride;
        uint32_t x = 0;

        // Phase 1: Pure Tone Curve Mapping
        for (; x + 16 <= width; x += 16) {
            uint8x16x4_t rgba = vld4q_u8(row + x * 4);

            uint8x16_t r0 = vqtbl4q_u8(tab0, rgba.val[0]);
            uint8x16_t r1 = vqtbl4q_u8(tab1, vsubq_u8(rgba.val[0], v64));
            uint8x16_t r2 = vqtbl4q_u8(tab2, vsubq_u8(rgba.val[0], v128));
            uint8x16_t r3 = vqtbl4q_u8(tab3, vsubq_u8(rgba.val[0], v192));
            rgba.val[0] = vorrq_u8(vorrq_u8(r0, r1), vorrq_u8(r2, r3));

            uint8x16_t g0 = vqtbl4q_u8(tab0, rgba.val[1]);
            uint8x16_t g1 = vqtbl4q_u8(tab1, vsubq_u8(rgba.val[1], v64));
            uint8x16_t g2 = vqtbl4q_u8(tab2, vsubq_u8(rgba.val[1], v128));
            uint8x16_t g3 = vqtbl4q_u8(tab3, vsubq_u8(rgba.val[1], v192));
            rgba.val[1] = vorrq_u8(vorrq_u8(g0, g1), vorrq_u8(g2, g3));

            uint8x16_t b0 = vqtbl4q_u8(tab0, rgba.val[2]);
            uint8x16_t b1 = vqtbl4q_u8(tab1, vsubq_u8(rgba.val[2], v64));
            uint8x16_t b2 = vqtbl4q_u8(tab2, vsubq_u8(rgba.val[2], v128));
            uint8x16_t b3 = vqtbl4q_u8(tab3, vsubq_u8(rgba.val[2], v192));
            rgba.val[2] = vorrq_u8(vorrq_u8(b0, b1), vorrq_u8(b2, b3));

            vst4q_u8(row + x * 4, rgba);
        }
        for (; x < width; x++) {
            uint8_t* pix = row + x * 4;
            pix[0] = lut[pix[0]];
            pix[1] = lut[pix[1]];
            pix[2] = lut[pix[2]];
        }

        // Phase 2: Chroma & Tint Adjustment (Hot L1 Cache)
        if (apply_chroma) {
            x = 0;
            for (; x + 16 <= width; x += 16) {
                uint8x16x4_t rgba = vld4q_u8(row + x * 4);

                uint16x8_t luma_lo16 = vmull_u8(vget_low_u8(rgba.val[0]), vdup_n_u8(77));
                luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(rgba.val[1]), vdup_n_u8(150));
                luma_lo16 = vmlal_u8(luma_lo16, vget_low_u8(rgba.val[2]), vdup_n_u8(29));
                uint8x8_t y_lo = vshrn_n_u16(luma_lo16, 8);

                uint16x8_t luma_hi16 = vmull_u8(vget_high_u8(rgba.val[0]), vdup_n_u8(77));
                luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(rgba.val[1]), vdup_n_u8(150));
                luma_hi16 = vmlal_u8(luma_hi16, vget_high_u8(rgba.val[2]), vdup_n_u8(29));
                uint8x8_t y_hi = vshrn_n_u16(luma_hi16, 8);

                int16x8_t y_lo_16 = vreinterpretq_s16_u16(vmovl_u8(y_lo));
                int16x8_t y_hi_16 = vreinterpretq_s16_u16(vmovl_u8(y_hi));

                // Red channel widening saturation + tint (32-bit math prevents 16-bit signed overflow artifacts)
                int16x8_t r_diff_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(rgba.val[0]))), y_lo_16);
                int16x8_t r_diff_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(rgba.val[0]))), y_hi_16);

                int32x4_t r_p_lo0 = vmull_n_s16(vget_low_s16(r_diff_lo), scale_uv);
                int32x4_t r_p_lo1 = vmull_n_s16(vget_high_s16(r_diff_lo), scale_uv);
                int16x8_t r_delta_lo = vcombine_s16(vshrn_n_s32(r_p_lo0, 8), vshrn_n_s32(r_p_lo1, 8));
                int16x8_t r_out_lo = vaddq_s16(vaddq_s16(y_lo_16, r_delta_lo), v_sr);

                int32x4_t r_p_hi0 = vmull_n_s16(vget_low_s16(r_diff_hi), scale_uv);
                int32x4_t r_p_hi1 = vmull_n_s16(vget_high_s16(r_diff_hi), scale_uv);
                int16x8_t r_delta_hi = vcombine_s16(vshrn_n_s32(r_p_hi0, 8), vshrn_n_s32(r_p_hi1, 8));
                int16x8_t r_out_hi = vaddq_s16(vaddq_s16(y_hi_16, r_delta_hi), v_sr);

                rgba.val[0] = vcombine_u8(vqmovun_s16(r_out_lo), vqmovun_s16(r_out_hi));

                // Green channel widening saturation + tint
                int16x8_t g_diff_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(rgba.val[1]))), y_lo_16);
                int16x8_t g_diff_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(rgba.val[1]))), y_hi_16);

                int32x4_t g_p_lo0 = vmull_n_s16(vget_low_s16(g_diff_lo), scale_uv);
                int32x4_t g_p_lo1 = vmull_n_s16(vget_high_s16(g_diff_lo), scale_uv);
                int16x8_t g_delta_lo = vcombine_s16(vshrn_n_s32(g_p_lo0, 8), vshrn_n_s32(g_p_lo1, 8));
                int16x8_t g_out_lo = vaddq_s16(vaddq_s16(y_lo_16, g_delta_lo), v_sg);

                int32x4_t g_p_hi0 = vmull_n_s16(vget_low_s16(g_diff_hi), scale_uv);
                int32x4_t g_p_hi1 = vmull_n_s16(vget_high_s16(g_diff_hi), scale_uv);
                int16x8_t g_delta_hi = vcombine_s16(vshrn_n_s32(g_p_hi0, 8), vshrn_n_s32(g_p_hi1, 8));
                int16x8_t g_out_hi = vaddq_s16(vaddq_s16(y_hi_16, g_delta_hi), v_sg);

                rgba.val[1] = vcombine_u8(vqmovun_s16(g_out_lo), vqmovun_s16(g_out_hi));

                // Blue channel widening saturation + tint
                int16x8_t b_diff_lo = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_low_u8(rgba.val[2]))), y_lo_16);
                int16x8_t b_diff_hi = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(vget_high_u8(rgba.val[2]))), y_hi_16);

                int32x4_t b_p_lo0 = vmull_n_s16(vget_low_s16(b_diff_lo), scale_uv);
                int32x4_t b_p_lo1 = vmull_n_s16(vget_high_s16(b_diff_lo), scale_uv);
                int16x8_t b_delta_lo = vcombine_s16(vshrn_n_s32(b_p_lo0, 8), vshrn_n_s32(b_p_lo1, 8));
                int16x8_t b_out_lo = vaddq_s16(vaddq_s16(y_lo_16, b_delta_lo), v_sb);

                int32x4_t b_p_hi0 = vmull_n_s16(vget_low_s16(b_diff_hi), scale_uv);
                int32x4_t b_p_hi1 = vmull_n_s16(vget_high_s16(b_diff_hi), scale_uv);
                int16x8_t b_delta_hi = vcombine_s16(vshrn_n_s32(b_p_hi0, 8), vshrn_n_s32(b_p_hi1, 8));
                int16x8_t b_out_hi = vaddq_s16(vaddq_s16(y_hi_16, b_delta_hi), v_sb);

                rgba.val[2] = vcombine_u8(vqmovun_s16(b_out_lo), vqmovun_s16(b_out_hi));

                vst4q_u8(row + x * 4, rgba);
            }
            for (; x < width; x++) {
                uint8_t* pix = row + x * 4;
                int r = pix[0], g = pix[1], b = pix[2];
                int luma = (r * 77 + g * 150 + b * 29) >> 8;
                int r_sat = luma + (((r - luma) * (int)scale_uv) >> 8);
                int g_sat = luma + (((g - luma) * (int)scale_uv) >> 8);
                int b_sat = luma + (((b - luma) * (int)scale_uv) >> 8);
                pix[0] = clamp_u8(r_sat + s_r);
                pix[1] = clamp_u8(g_sat + s_g);
                pix[2] = clamp_u8(b_sat + s_b);
            }
        }
    }
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeProcessHardwareBuffer(
    JNIEnv *env, jclass clazz, jobject hwBuffer, jint lookId, jfloatArray snapshot) {
    (void)clazz;
    if (!hwBuffer || !is_supported_look_id(lookId)) return;

    const int use_user_lut = is_user_lut_id(lookId);
    UserLutSlot user_slot = {0};
    pthread_mutex_lock(&s_grade_lock);
    GradeTuning tuning = capture_grade_tuning(env, snapshot);
    int is_p3 = capture_is_p3(env, snapshot);
    int has_fine_tuning = has_active_grade_tuning(tuning);

    if (use_user_lut) {
        if (!clone_user_lut_cpu(lookId, &user_slot) && !has_fine_tuning) {
            pthread_mutex_unlock(&s_grade_lock);
            return;
        }
    } else if (lookId == 0 && !has_fine_tuning) {
        pthread_mutex_unlock(&s_grade_lock);
        return;
    }

    if (!s_luts_initialized) {
        init_look_luts();
    }

    update_active_luts(use_user_lut ? 0 : lookId, tuning);

    const LookProfile* prof = (!use_user_lut && lookId >= 0 && lookId < 13) ? &s_look_profiles[lookId] : &s_look_profiles[0];
    uint8_t lut_y[256];
    memcpy(lut_y, s_active_lut_y, sizeof(lut_y));
    int16_t scale_uv = (int16_t)roundf(s_active_saturation * 256.0f);
    int16_t shift_u = (int16_t)roundf(s_active_shift_u);
    int16_t shift_v = (int16_t)roundf(s_active_shift_v);
    int is_monochrome = prof->is_monochrome;
    pthread_mutex_unlock(&s_grade_lock);

    AHardwareBuffer* buffer = AHardwareBuffer_fromHardwareBuffer(env, hwBuffer);
    if (!buffer) {
        free_user_lut_slot(&user_slot);
        return;
    }

    AHardwareBuffer_Desc desc;
    AHardwareBuffer_describe(buffer, &desc);

    // Issue #95 Fix: Ignore PiP minimap / Zoom Stabilization preview buffers (< 640x480)
    if (desc.width < 640 || desc.height < 480) {
        free_user_lut_slot(&user_slot);
        return;
    }

    AHardwareBuffer_Planes planes;
    int res = AHardwareBuffer_lockPlanes(buffer,
        AHARDWAREBUFFER_USAGE_CPU_READ_OFTEN | AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN,
        -1, NULL, &planes);

    if (res != 0) {
        res = AHardwareBuffer_lockPlanes(buffer,
            AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN,
            -1, NULL, &planes);
    }

    int is_rgba = (desc.format == 1 || desc.format == 2 || desc.format == 3);

    if (res != 0) {
        void* virt = NULL;
        res = AHardwareBuffer_lock(buffer,
            AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN,
            -1, NULL, &virt);
        if (res == 0 && virt) {
            if (is_rgba) {
                if (user_slot.valid) {
                    user_lut_grade_color_mt(&user_slot, (uint8_t*)virt, desc.width, desc.height, 4, desc.stride * 4,
                                            tuning, is_p3);
                } else if (!use_user_lut || has_fine_tuning) {
                    neon_grade_rgba((uint8_t*)virt, desc.width, desc.height, desc.stride * 4,
                                    lut_y, scale_uv, shift_u, shift_v, is_monochrome);
                }
            } else {
                uint32_t y_size = desc.stride * desc.height;
                uint8_t* uv_data = (uint8_t*)virt + y_size;
                uint32_t uv_h = desc.height / 2;
                if (user_slot.valid) {
                    user_lut_grade_yuv420(&user_slot, (uint8_t*)virt, desc.stride, uv_data, desc.stride,
                                          desc.width, desc.height, 0);
                }
                if (!user_slot.valid || has_fine_tuning) {
                    neon_grade_y((uint8_t*)virt, desc.width, desc.height, desc.stride, lut_y);
                    if (is_monochrome) {
                        for (uint32_t y = 0; y < uv_h; y++) {
                            memset(uv_data + y * desc.stride, 128, desc.width);
                        }
                    } else {
                        neon_grade_uv_nv12(uv_data, desc.width, uv_h, desc.stride, scale_uv, shift_u, shift_v);
                    }
                }
            }
            AHardwareBuffer_unlock(buffer, NULL);
        }
        free_user_lut_slot(&user_slot);
        return;
    }

    uint32_t width = desc.width;
    uint32_t height = desc.height;

    if (is_rgba) {
        if (user_slot.valid) {
            user_lut_grade_color_mt(&user_slot, (uint8_t*)planes.planes[0].data, width, height, 4,
                                    planes.planes[0].rowStride, tuning, is_p3);
        } else if (!use_user_lut || has_fine_tuning) {
            neon_grade_rgba((uint8_t*)planes.planes[0].data, width, height,
                            planes.planes[0].rowStride, lut_y, scale_uv, shift_u, shift_v, is_monochrome);
        }
    } else if (planes.planeCount == 1) {
        uint32_t y_size = planes.planes[0].rowStride * height;
        uint8_t* uv_data = (uint8_t*)planes.planes[0].data + y_size;
        uint32_t uv_h = (height + 1) / 2;
        if (user_slot.valid) {
            user_lut_grade_yuv420(&user_slot, (uint8_t*)planes.planes[0].data, planes.planes[0].rowStride,
                                  uv_data, planes.planes[0].rowStride, width, height, 0);
        }
        if (!user_slot.valid || has_fine_tuning) {
            neon_grade_y((uint8_t*)planes.planes[0].data, width, height,
                         planes.planes[0].rowStride, lut_y);
            if (is_monochrome) {
                for (uint32_t y = 0; y < uv_h; y++) {
                    memset(uv_data + y * planes.planes[0].rowStride, 128, width);
                }
            } else {
                neon_grade_uv_nv12(uv_data, width, uv_h, planes.planes[0].rowStride, scale_uv, shift_u, shift_v);
            }
        }
    } else {
        uint32_t uv_h = (height + 1) / 2;
        int is_interleaved = (planes.planeCount >= 2 && planes.planes[1].pixelStride == 2);
        if (!is_interleaved && planes.planeCount == 2) {
            is_interleaved = 1;
        }
        uint32_t uv_stride = planes.planes[1].rowStride ? planes.planes[1].rowStride : width;
        uint8_t* uv_data = (uint8_t*)planes.planes[1].data;
        int16_t shift_even = shift_u;
        int16_t shift_odd = shift_v;
        int is_nv21 = 0;
        if (planes.planeCount >= 3 && planes.planes[2].data && planes.planes[2].data < planes.planes[1].data) {
            uv_data = (uint8_t*)planes.planes[2].data;
            shift_even = shift_v;
            shift_odd = shift_u;
            is_nv21 = 1;
        }

        if (user_slot.valid && is_interleaved) {
            user_lut_grade_yuv420(&user_slot, (uint8_t*)planes.planes[0].data, planes.planes[0].rowStride,
                                  uv_data, uv_stride, width, height, is_nv21);
        }
        if (!user_slot.valid || has_fine_tuning) {
            neon_grade_y((uint8_t*)planes.planes[0].data, width, height,
                         planes.planes[0].rowStride, lut_y);
            if (is_interleaved) {
                if (is_monochrome) {
                    for (uint32_t y = 0; y < uv_h; y++) {
                        memset(uv_data + y * uv_stride, 128, width);
                    }
                } else {
                    neon_grade_uv_nv12(uv_data, width, uv_h, uv_stride, scale_uv, shift_even, shift_odd);
                }
            }
        }
    }

    AHardwareBuffer_unlock(buffer, NULL);
    free_user_lut_slot(&user_slot);
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeProcessRasterImage(
    JNIEnv *env, jclass clazz, jlong dataPtr, jint width, jint height, jint channels, jint stride, jint lookId, jfloatArray snapshot) {
    (void)clazz;
    if (dataPtr == 0 || width <= 0 || height <= 0 || (channels != 3 && channels != 4) || stride <= 0) {
        LOGE("nativeProcessRasterImage: invalid arguments (ptr=0x%lx, w=%d, h=%d, ch=%d, stride=%d)",
             (unsigned long)dataPtr, width, height, channels, stride);
        return;
    }

    if (!is_supported_look_id(lookId)) lookId = 0;
    const int use_user_lut = is_user_lut_id(lookId);
    UserLutSlot user_slot = {0};

    pthread_mutex_lock(&s_grade_lock);
    GradeTuning tuning = capture_grade_tuning(env, snapshot);
    int is_p3 = capture_is_p3(env, snapshot);
    int has_fine_tuning = has_active_grade_tuning(tuning);

    if (use_user_lut) {
        if (!clone_user_lut_cpu(lookId, &user_slot) && !has_fine_tuning) {
            pthread_mutex_unlock(&s_grade_lock);
            return;
        }
    } else if (lookId == 0 && !has_fine_tuning) {
        pthread_mutex_unlock(&s_grade_lock);
        return;
    }

    if (!s_luts_initialized) {
        init_look_luts();
    }

    update_active_luts(use_user_lut ? 0 : lookId, tuning);

    const LookProfile* prof = (!use_user_lut && lookId >= 0 && lookId < 13) ? &s_look_profiles[lookId] : &s_look_profiles[0];
    int is_monochrome = prof->is_monochrome;

    float sat = s_active_saturation;
    float shift_u = s_active_shift_u;
    float shift_v = s_active_shift_v;
    CaptureGrade grade;
    memcpy(grade.luma, s_luma_roll_off, sizeof(grade.luma));
    memcpy(grade.tint_weight, s_tint_weight, sizeof(grade.tint_weight));
    memcpy(grade.saturation_weight, s_sat_weight, sizeof(grade.saturation_weight));
    grade.roll_off_active = s_roll_off_active;
    pthread_mutex_unlock(&s_grade_lock);

    LOGI("ProPatcher: Grading Captured Photo: %dx%d (%d channels, stride=%d), Look=%d, UserLut=%d, P3=%d, Mono=%d, Sat=%.2f",
         width, height, channels, stride, lookId, user_slot.valid, is_p3, is_monochrome, sat);

    if (user_slot.valid) {
        user_lut_grade_color_mt(&user_slot, (uint8_t*)dataPtr, (uint32_t)width, (uint32_t)height,
                                (uint32_t)channels, (uint32_t)stride, tuning, is_p3);
        free_user_lut_slot(&user_slot);
    } else if (!use_user_lut || has_fine_tuning) {
        lut_grade_raster((uint8_t*)dataPtr, (uint32_t)width, (uint32_t)height, (uint32_t)channels, (uint32_t)stride,
                         sat, shift_u, shift_v, is_monochrome, &grade);
    }
}

static inline uint8x8_t rgb_luma8(uint8x8_t r, uint8x8_t g, uint8x8_t b) {
    uint16x8_t sum = vmull_u8(r, vdup_n_u8(77));
    sum = vmlal_u8(sum, g, vdup_n_u8(150));
    return vshrn_n_u16(vmlal_u8(sum, b, vdup_n_u8(29)), 8);
}

static void read_edge_luma(uint8_t* luma, const uint8_t* row, int width, int channels) {
    if (channels == 1) {
        memcpy(luma, row, (size_t)width);
        return;
    }
    int x = 0;
    for (; x <= width - 8; x += 8) {
        uint8x8x3_t rgb;
        if (channels == 3) {
            rgb = vld3_u8(row + 3 * x);
        } else {
            uint8x8x4_t rgba = vld4_u8(row + 4 * x);
            rgb = (uint8x8x3_t){{rgba.val[0], rgba.val[1], rgba.val[2]}};
        }
        vst1_u8(luma + x, rgb_luma8(rgb.val[0], rgb.val[1], rgb.val[2]));
    }
    for (; x < width; x++) {
        const uint8_t* rgb = row + (size_t)x * channels;
        luma[x] = (uint8_t)((77 * rgb[0] + 150 * rgb[1] + 29 * rgb[2]) >> 8);
    }
}

static void compute_edge_hblur_5(const uint8_t* src, uint8_t* dst, int width) {
    for (int x = 0; x < 2 && x < width; x++) {
        int xm2 = x >= 2 ? x - 2 : 0;
        int xm1 = x >= 1 ? x - 1 : 0;
        int xp1 = x + 1 < width ? x + 1 : width - 1;
        int xp2 = x + 2 < width ? x + 2 : width - 1;
        dst[x] = (uint8_t)((src[xm2] + 4 * src[xm1] + 6 * src[x] + 4 * src[xp1] + src[xp2] + 8) >> 4);
    }
    int x = 2;
    const uint16x8_t k6 = vdupq_n_u16(6);
    for (; x <= width - 10; x += 8) {
        uint8x8_t s_m2 = vld1_u8(src + x - 2);
        uint8x8_t s_m1 = vld1_u8(src + x - 1);
        uint8x8_t s_0  = vld1_u8(src + x);
        uint8x8_t s_p1 = vld1_u8(src + x + 1);
        uint8x8_t s_p2 = vld1_u8(src + x + 2);
        uint16x8_t sum = vaddl_u8(s_m2, s_p2);
        sum = vaddq_u16(sum, vshlq_n_u16(vaddl_u8(s_m1, s_p1), 2));
        sum = vmlaq_u16(sum, vmovl_u8(s_0), k6);
        vst1_u8(dst + x, vrshrn_n_u16(sum, 4));
    }
    for (; x < width; x++) {
        int xm2 = x >= 2 ? x - 2 : 0;
        int xm1 = x >= 1 ? x - 1 : 0;
        int xp1 = x + 1 < width ? x + 1 : width - 1;
        int xp2 = x + 2 < width ? x + 2 : width - 1;
        dst[x] = (uint8_t)((src[xm2] + 4 * src[xm1] + 6 * src[x] + 4 * src[xp1] + src[xp2] + 8) >> 4);
    }
}

// Adjust visible edges and optionally smooth flat-area noise using a 5x5 DoG-scale
// binomial filter so Photo Sharpness (Soft/Natural) visibly cancels multi-pixel HDR+
// unsharp halos while Light Noise Reduction cleans flat regions without smearing edges.
static void compute_edge_hblur_5_wide(const uint8_t* src, uint8_t* dst, int width) {
    for (int x = 0; x < 2 && x < width; x++) {
        int xm2 = x >= 2 ? x - 2 : 0;
        int xm1 = x >= 1 ? x - 1 : 0;
        int xp1 = x + 1 < width ? x + 1 : width - 1;
        int xp2 = x + 2 < width ? x + 2 : width - 1;
        dst[x] = (uint8_t)((src[xm2] + 2 * src[xm1] + 2 * src[x] + 2 * src[xp1] + src[xp2] + 4) >> 3);
    }
    int x = 2;
    for (; x <= width - 10; x += 8) {
        uint8x8_t s_m2 = vld1_u8(src + x - 2);
        uint8x8_t s_m1 = vld1_u8(src + x - 1);
        uint8x8_t s_0  = vld1_u8(src + x);
        uint8x8_t s_p1 = vld1_u8(src + x + 1);
        uint8x8_t s_p2 = vld1_u8(src + x + 2);
        uint16x8_t sum = vaddl_u8(s_m2, s_p2);
        uint16x8_t mid3 = vaddq_u16(vaddl_u8(s_m1, s_p1), vmovl_u8(s_0));
        sum = vaddq_u16(sum, vshlq_n_u16(mid3, 1));
        vst1_u8(dst + x, vrshrn_n_u16(sum, 3));
    }
    for (; x < width; x++) {
        int xm2 = x >= 2 ? x - 2 : 0;
        int xm1 = x >= 1 ? x - 1 : 0;
        int xp1 = x + 1 < width ? x + 1 : width - 1;
        int xp2 = x + 2 < width ? x + 2 : width - 1;
        dst[x] = (uint8_t)((src[xm2] + 2 * src[xm1] + 2 * src[x] + 2 * src[xp1] + src[xp2] + 4) >> 3);
    }
}

static void read_row_rgb_planes(uint8_t* r, uint8_t* g, uint8_t* b, const uint8_t* row, int width, int channels) {
    int x = 0;
    if (channels == 3) {
        for (; x <= width - 8; x += 8) {
            uint8x8x3_t p = vld3_u8(row + (size_t)x * 3);
            vst1_u8(r + x, p.val[0]);
            vst1_u8(g + x, p.val[1]);
            vst1_u8(b + x, p.val[2]);
        }
        for (; x < width; x++) {
            const uint8_t* px = row + (size_t)x * 3;
            r[x] = px[0];
            g[x] = px[1];
            b[x] = px[2];
        }
    } else {
        for (; x <= width - 8; x += 8) {
            uint8x8x4_t p = vld4_u8(row + (size_t)x * 4);
            vst1_u8(r + x, p.val[0]);
            vst1_u8(g + x, p.val[1]);
            vst1_u8(b + x, p.val[2]);
        }
        for (; x < width; x++) {
            const uint8_t* px = row + (size_t)x * 4;
            r[x] = px[0];
            g[x] = px[1];
            b[x] = px[2];
        }
    }
}

// Smooth flat-area chroma noise in RGB/RGBA without shifting pixel luminance.
static void smooth_chroma_light(uint8_t* data, int width, int height, int channels, int stride) {
    if (channels < 3 || width < 5 || height < 5) return;
    uint8_t* buf = malloc((size_t)width * 20);
    if (!buf) return;
    uint8_t* u[5];
    uint8_t* hr[5];
    uint8_t* hg[5];
    uint8_t* hb[5];
    for (int i = 0; i < 5; i++) {
        u[i] = buf + (size_t)i * width;
        hr[i] = buf + (size_t)(5 + i) * width;
        hg[i] = buf + (size_t)(10 + i) * width;
        hb[i] = buf + (size_t)(15 + i) * width;
    }
    uint8_t* row_rgb = malloc((size_t)width * 3);
    if (!row_rgb) {
        free(buf);
        return;
    }
    uint8_t* rr = row_rgb;
    uint8_t* rg = row_rgb + width;
    uint8_t* rb = row_rgb + 2 * width;

    for (int i = 0; i < 5; i++) {
        int sy = i <= 2 ? 0 : (i - 2 < height ? i - 2 : height - 1);
        const uint8_t* srow = data + (size_t)sy * stride;
        read_edge_luma(u[i], srow, width, channels);
        read_row_rgb_planes(rr, rg, rb, srow, width, channels);
        compute_edge_hblur_5_wide(rr, hr[i], width);
        compute_edge_hblur_5_wide(rg, hg[i], width);
        compute_edge_hblur_5_wide(rb, hb[i], width);
    }

    for (int y = 0; y < height; y++) {
        uint8_t* row = data + (size_t)y * stride;
        int x = 1;
        for (; x <= width - 9; x += 8) {
            uint8x8_t grad1 = vmax_u8(
                vabd_u8(vld1_u8(u[2] + x - 1), vld1_u8(u[2] + x + 1)),
                vabd_u8(vld1_u8(u[1] + x), vld1_u8(u[3] + x))
            );
            uint8x8_t allow = vcle_u8(grad1, vdup_n_u8(18));
            uint16x8_t sr = vaddq_u16(
                vaddl_u8(vld1_u8(hr[0] + x), vld1_u8(hr[4] + x)),
                vshlq_n_u16(vaddq_u16(vaddl_u8(vld1_u8(hr[1] + x), vld1_u8(hr[3] + x)), vmovl_u8(vld1_u8(hr[2] + x))), 1)
            );
            uint16x8_t sg = vaddq_u16(
                vaddl_u8(vld1_u8(hg[0] + x), vld1_u8(hg[4] + x)),
                vshlq_n_u16(vaddq_u16(vaddl_u8(vld1_u8(hg[1] + x), vld1_u8(hg[3] + x)), vmovl_u8(vld1_u8(hg[2] + x))), 1)
            );
            uint16x8_t sb = vaddq_u16(
                vaddl_u8(vld1_u8(hb[0] + x), vld1_u8(hb[4] + x)),
                vshlq_n_u16(vaddq_u16(vaddl_u8(vld1_u8(hb[1] + x), vld1_u8(hb[3] + x)), vmovl_u8(vld1_u8(hb[2] + x))), 1)
            );
            uint8x8_t br = vrshrn_n_u16(sr, 3);
            uint8x8_t bg = vrshrn_n_u16(sg, 3);
            uint8x8_t bb = vrshrn_n_u16(sb, 3);
            uint8x8_t by = rgb_luma8(br, bg, bb);

            uint8_t* px = row + (size_t)x * channels;
            uint8x8x4_t rgb;
            if (channels == 3) {
                uint8x8x3_t p = vld3_u8(px);
                rgb = (uint8x8x4_t){{p.val[0], p.val[1], p.val[2], vdup_n_u8(0)}};
            } else {
                rgb = vld4_u8(px);
            }
            int16x8_t dy = vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(by)), vreinterpretq_s16_u16(vmovl_u8(vld1_u8(u[2] + x))));
            int16x8_t dr = vsubq_s16(vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(br)), vreinterpretq_s16_u16(vmovl_u8(rgb.val[0]))), dy);
            int16x8_t dg = vsubq_s16(vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(bg)), vreinterpretq_s16_u16(vmovl_u8(rgb.val[1]))), dy);
            int16x8_t db = vsubq_s16(vsubq_s16(vreinterpretq_s16_u16(vmovl_u8(bb)), vreinterpretq_s16_u16(vmovl_u8(rgb.val[2]))), dy);
            uint16x8_t maxc = vmaxq_u16(vreinterpretq_u16_s16(vabsq_s16(dr)), vmaxq_u16(vreinterpretq_u16_s16(vabsq_s16(dg)), vreinterpretq_u16_s16(vabsq_s16(db))));
            uint16x8_t allow16 = vandq_u16(vtstq_u16(vmovl_u8(allow), vdupq_n_u16(0xff)), vcgeq_u16(maxc, vdupq_n_u16(2)));
            dr = vandq_s16(vreinterpretq_s16_u16(allow16), vmaxq_s16(vdupq_n_s16(-10), vminq_s16(vdupq_n_s16(10), vrshrq_n_s16(vmulq_n_s16(dr, 3), 2))));
            dg = vandq_s16(vreinterpretq_s16_u16(allow16), vmaxq_s16(vdupq_n_s16(-10), vminq_s16(vdupq_n_s16(10), vrshrq_n_s16(vmulq_n_s16(dg, 3), 2))));
            db = vandq_s16(vreinterpretq_s16_u16(allow16), vmaxq_s16(vdupq_n_s16(-10), vminq_s16(vdupq_n_s16(10), vrshrq_n_s16(vmulq_n_s16(db, 3), 2))));
            rgb.val[0] = vqmovun_s16(vaddq_s16(vreinterpretq_s16_u16(vmovl_u8(rgb.val[0])), dr));
            rgb.val[1] = vqmovun_s16(vaddq_s16(vreinterpretq_s16_u16(vmovl_u8(rgb.val[1])), dg));
            rgb.val[2] = vqmovun_s16(vaddq_s16(vreinterpretq_s16_u16(vmovl_u8(rgb.val[2])), db));
            if (channels == 3) {
                uint8x8x3_t p = {{rgb.val[0], rgb.val[1], rgb.val[2]}};
                vst3_u8(px, p);
            } else {
                vst4_u8(px, rgb);
            }
        }
        uint8_t* ru = u[0];
        uint8_t* rhr = hr[0];
        uint8_t* rhg = hg[0];
        uint8_t* rhb = hb[0];
        for (int i = 0; i < 4; i++) {
            u[i] = u[i + 1];
            hr[i] = hr[i + 1];
            hg[i] = hg[i + 1];
            hb[i] = hb[i + 1];
        }
        u[4] = ru;
        hr[4] = rhr;
        hg[4] = rhg;
        hb[4] = rhb;
        int ny = y + 3;
        if (ny >= height) ny = height - 1;
        const uint8_t* nrow = data + (size_t)ny * stride;
        read_edge_luma(u[4], nrow, width, channels);
        read_row_rgb_planes(rr, rg, rb, nrow, width, channels);
        compute_edge_hblur_5_wide(rr, hr[4], width);
        compute_edge_hblur_5_wide(rg, hg[4], width);
        compute_edge_hblur_5_wide(rb, hb[4], width);
    }
    free(row_rgb);
    free(buf);
}

static void compute_hblur_3(const uint8_t* src, uint8_t* dst, int width) {
    dst[0] = src[0];
    int x = 1;
    for (; x <= width - 9; x += 8) {
        uint16x8_t sum = vaddl_u8(vld1_u8(src + x - 1), vld1_u8(src + x + 1));
        sum = vaddq_u16(sum, vshlq_n_u16(vmovl_u8(vld1_u8(src + x)), 1));
        vst1_u8(dst + x, vrshrn_n_u16(sum, 2));
    }
    for (; x < width; x++) {
        int xm = x > 0 ? x - 1 : 0;
        int xp = x + 1 < width ? x + 1 : width - 1;
        dst[x] = (uint8_t)((src[xm] + 2 * src[x] + src[xp] + 2) >> 2);
    }
}

// Adjust visible edges and apply Photo Noise Reduction (nr_mode: 0=Off, 1=Light, 2=Default).
// Sharpness (Soft/Natural) uses 5x5 DoG-scale macro edge attenuation; NR Light gently smooths
// flat luma+chroma regions while preserving edges; NR Off recovers 3x3 fine micro-texture
// without introducing macro-edge halos.
static void adjust_jpeg_edges(uint8_t* data, int width, int height, int channels, int stride,
                              int strength, int nr_mode) {
    if (nr_mode == 1 && channels >= 3) {
        smooth_chroma_light(data, width, height, channels, stride);
    }
    uint8_t* buf = malloc((size_t)width * 13);
    if (!buf) return;
    uint8_t* u[5];
    uint8_t* h[5];
    uint8_t* h3[3];
    for (int i = 0; i < 5; i++) {
        u[i] = buf + (size_t)i * width;
        h[i] = buf + (size_t)(5 + i) * width;
    }
    for (int i = 0; i < 3; i++) {
        h3[i] = buf + (size_t)(10 + i) * width;
    }

    const int use_wide = (strength >= 96);
    int edge_scale = strength < 0
        ? (abs(strength) * 80 + 64) >> 7
        : (use_wide
            ? (abs(strength) * 120 + 64) >> 7
            : (abs(strength) * 160 + 64) >> 7);
    if (edge_scale > 128) edge_scale = 128;
    const uint8x8_t scale = vdup_n_u8((uint8_t)edge_scale);
    const uint8x8_t sharpen = vdup_n_u8(strength < 0 ? 255 : 0);
    const uint8_t edge_thresh_val = strength > 0 ? 2 : (strength < 0 ? 6 : 255);
    const uint8x8_t edge_thresh = vdup_n_u8(edge_thresh_val);
    const uint8x8_t flat_thresh = vdup_n_u8(14);
    const int cap_edge_val = use_wide ? 72 : (strength > 0 ? 52 : 40);
    const uint8x8_t cap_edge = vdup_n_u8((uint8_t)cap_edge_val);
    const uint8x8_t cap_flat = vdup_n_u8(12);
    const uint8x8_t scale_flat = vdup_n_u8(80);
    const uint8x8_t tex_thresh = vdup_n_u8(20);
    const uint8x8_t tex_soft_max = vdup_n_u8(16);
    const uint8x8_t cap_tex = vdup_n_u8(6);
    const uint8x8_t scale_tex = vdup_n_u8(84);
    const uint16x8_t k6 = vdupq_n_u16(6);

    read_edge_luma(u[2], data, width, channels);
    memcpy(u[0], u[2], (size_t)width);
    memcpy(u[1], u[2], (size_t)width);
    read_edge_luma(u[3], data + (size_t)(height > 1 ? 1 : 0) * stride, width, channels);
    read_edge_luma(u[4], data + (size_t)(height > 2 ? 2 : height - 1) * stride, width, channels);
    for (int i = 0; i < 5; i++) {
        if (use_wide) {
            compute_edge_hblur_5_wide(u[i], h[i], width);
        } else {
            compute_edge_hblur_5(u[i], h[i], width);
        }
    }
    if (nr_mode == 0) {
        for (int i = 0; i < 3; i++) {
            compute_hblur_3(u[i + 1], h3[i], width);
        }
    }

    for (int y = 0; y < height; y++) {
        uint8_t* row = data + (size_t)y * stride;
        int x = 2;
        for (; x <= width - 10; x += 8) {
            uint8x8_t blur;
            if (use_wide) {
                uint16x8_t bsum = vaddl_u8(vld1_u8(h[0] + x), vld1_u8(h[4] + x));
                uint16x8_t mid3 = vaddq_u16(vaddl_u8(vld1_u8(h[1] + x), vld1_u8(h[3] + x)), vmovl_u8(vld1_u8(h[2] + x)));
                bsum = vaddq_u16(bsum, vshlq_n_u16(mid3, 1));
                blur = vrshrn_n_u16(bsum, 3);
            } else {
                uint8x8_t bsum_lo = vld1_u8(h[0] + x);
                uint16x8_t bsum = vaddl_u8(bsum_lo, vld1_u8(h[4] + x));
                bsum = vaddq_u16(bsum, vshlq_n_u16(vaddl_u8(vld1_u8(h[1] + x), vld1_u8(h[3] + x)), 2));
                bsum = vmlaq_u16(bsum, vmovl_u8(vld1_u8(h[2] + x)), k6);
                blur = vrshrn_n_u16(bsum, 4);
            }

            uint8x8_t mid = vld1_u8(u[2] + x);
            uint8x8_t residual = vabd_u8(blur, mid);
            uint8x8_t grad1 = vmax_u8(
                vabd_u8(vld1_u8(u[2] + x - 1), vld1_u8(u[2] + x + 1)),
                vabd_u8(vld1_u8(u[1] + x), vld1_u8(u[3] + x))
            );
            uint8x8_t grad2 = vmax_u8(
                vabd_u8(vld1_u8(u[2] + x - 2), vld1_u8(u[2] + x + 2)),
                vabd_u8(vld1_u8(u[0] + x), vld1_u8(u[4] + x))
            );
            uint8x8_t edge = vmax_u8(grad1, grad2);
            uint8x8_t edge_eff = edge;
            if (strength > 0) {
                edge_eff = vmax_u8(edge, vqshl_n_u8(residual, 1));
            }
            uint8x8_t active = vcge_u8(edge_eff, edge_thresh);
            uint8x8_t amount = vmin_u8(residual, cap_edge);
            amount = vrshrn_n_u16(vmull_u8(amount, scale), 7);
            amount = vand_u8(amount, active);
            uint8x8_t brighten = veor_u8(vcgt_u8(blur, mid), sharpen);
            uint8x8_t noise_amount = vdup_n_u8(0);
            uint8x8_t noise_brighten = vcgt_u8(blur, mid);
            if (nr_mode == 1) {
                uint8x8_t flat = vcle_u8(edge, flat_thresh);
                uint8x8_t smooth = vrshrn_n_u16(vmull_u8(vmin_u8(residual, cap_flat), scale_flat), 7);
                noise_amount = vand_u8(flat, smooth);
            } else if (nr_mode == 0) {
                uint16x8_t s3 = vaddl_u8(vld1_u8(h3[0] + x), vld1_u8(h3[2] + x));
                s3 = vaddq_u16(s3, vshlq_n_u16(vmovl_u8(vld1_u8(h3[1] + x)), 1));
                uint8x8_t blur3 = vrshrn_n_u16(s3, 2);
                uint8x8_t res3 = vabd_u8(mid, blur3);
                uint8x8_t allow_tex = vcle_u8(edge, tex_thresh);
                if (strength > 0) {
                    allow_tex = vbic_u8(allow_tex, vcgt_u8(edge, tex_soft_max));
                }
                uint8x8_t tex = vrshrn_n_u16(vmull_u8(vmin_u8(res3, cap_tex), scale_tex), 7);
                noise_amount = vand_u8(allow_tex, tex);
                noise_brighten = vcgt_u8(mid, blur3);
            }
            if (nr_mode == 0 || nr_mode == 1) {
                // Combine the signed corrections before clipping. Their caps fit in int8_t.
                int8x8_t edge_delta = vreinterpret_s8_u8(amount);
                int8x8_t noise_delta = vreinterpret_s8_u8(noise_amount);
                edge_delta = vbsl_s8(brighten, edge_delta, vneg_s8(edge_delta));
                noise_delta = vbsl_s8(noise_brighten, noise_delta, vneg_s8(noise_delta));
                int8x8_t delta = vadd_s8(edge_delta, noise_delta);
                amount = vreinterpret_u8_s8(vabs_s8(delta));
                brighten = vcgt_s8(delta, vdup_n_s8(0));
            }
            uint8_t* pixels = row + (size_t)x * channels;
            if (channels == 1) {
                vst1_u8(pixels, vbsl_u8(brighten, vqadd_u8(mid, amount), vqsub_u8(mid, amount)));
            } else {
                uint8x8x4_t rgb;
                if (channels == 3) {
                    uint8x8x3_t packed = vld3_u8(pixels);
                    rgb = (uint8x8x4_t){{packed.val[0], packed.val[1], packed.val[2], vdup_n_u8(0)}};
                } else {
                    rgb = vld4_u8(pixels);
                }
                uint8x8_t low = vmin_u8(rgb.val[0], vmin_u8(rgb.val[1], rgb.val[2]));
                uint8x8_t high = vmax_u8(rgb.val[0], vmax_u8(rgb.val[1], rgb.val[2]));
                amount = vmin_u8(amount, vbsl_u8(brighten, vmvn_u8(high), low));
                for (int c = 0; c < 3; c++) {
                    rgb.val[c] = vbsl_u8(brighten, vadd_u8(rgb.val[c], amount), vsub_u8(rgb.val[c], amount));
                }
                if (channels == 3) {
                    uint8x8x3_t packed = {{rgb.val[0], rgb.val[1], rgb.val[2]}};
                    vst3_u8(pixels, packed);
                } else {
                    vst4_u8(pixels, rgb);
                }
            }
        }
        for (int tx = 0; tx < width; tx++) {
            if (tx >= 2 && tx < x) continue;
            int xm1 = tx >= 1 ? tx - 1 : 0;
            int xp1 = tx + 1 < width ? tx + 1 : width - 1;
            int xm2 = tx >= 2 ? tx - 2 : 0;
            int xp2 = tx + 2 < width ? tx + 2 : width - 1;
            int grad1 = abs(u[2][xm1] - u[2][xp1]);
            int gradv1 = abs(u[1][tx] - u[3][tx]);
            if (gradv1 > grad1) grad1 = gradv1;
            int grad2 = abs(u[2][xm2] - u[2][xp2]);
            int gradv2 = abs(u[0][tx] - u[4][tx]);
            if (gradv2 > grad2) grad2 = gradv2;
            int edge = grad1 > grad2 ? grad1 : grad2;
            int blur = use_wide
                ? ((h[0][tx] + 2 * (h[1][tx] + h[2][tx] + h[3][tx]) + h[4][tx] + 4) >> 3)
                : ((h[0][tx] + 4 * h[1][tx] + 6 * h[2][tx] + 4 * h[3][tx] + h[4][tx] + 8) >> 4);
            int delta = blur - u[2][tx];
            int edge_eff = edge;
            if (strength > 0) {
                int r2 = abs(delta) << 1;
                if (r2 > 255) r2 = 255;
                if (r2 > edge_eff) edge_eff = r2;
            }
            int adjustment = 0;
            if (strength != 0 && edge_eff >= edge_thresh_val) {
                int amount = abs(delta) < cap_edge_val ? abs(delta) : cap_edge_val;
                amount = (amount * edge_scale + 64) >> 7;
                adjustment = ((delta > 0) != (strength < 0)) ? amount : -amount;
            }
            if (nr_mode == 1 && edge <= 14) {
                int amount = abs(delta) < 12 ? abs(delta) : 12;
                amount = (amount * 80 + 64) >> 7;
                adjustment += delta > 0 ? amount : -amount;
            } else if (nr_mode == 0 && edge <= (strength > 0 ? 16 : 20)) {
                int blur3 = (h3[0][tx] + 2 * h3[1][tx] + h3[2][tx] + 2) >> 2;
                int d3 = u[2][tx] - blur3;
                int amount = abs(d3) < 6 ? abs(d3) : 6;
                amount = (amount * 84 + 64) >> 7;
                adjustment += d3 > 0 ? amount : -amount;
            }
            if (!adjustment) continue;
            int amount = abs(adjustment);
            uint8_t* p = row + (size_t)tx * channels;
            const int color_channels = channels == 1 ? 1 : 3;
            for (int c = 0; c < color_channels; c++) {
                int headroom = adjustment > 0 ? 255 - p[c] : p[c];
                if (amount > headroom) amount = headroom;
            }
            for (int c = 0; c < color_channels; c++) p[c] += adjustment > 0 ? amount : -amount;
        }
        uint8_t* recycled_u = u[0];
        uint8_t* recycled_h = h[0];
        for (int i = 0; i < 4; i++) {
            u[i] = u[i + 1];
            h[i] = h[i + 1];
        }
        u[4] = recycled_u;
        h[4] = recycled_h;
        int next_y = y + 3;
        if (next_y >= height) next_y = height - 1;
        read_edge_luma(u[4], data + (size_t)next_y * stride, width, channels);
        if (use_wide) {
            compute_edge_hblur_5_wide(u[4], h[4], width);
        } else {
            compute_edge_hblur_5(u[4], h[4], width);
        }
        if (nr_mode == 0) {
            uint8_t* recycled_h3 = h3[0];
            h3[0] = h3[1];
            h3[1] = h3[2];
            h3[2] = recycled_h3;
            compute_hblur_3(u[3], h3[2], width);
        }
    }
    free(buf);
}

static inline int16x8_t jpeg_grain_delta(uint32x4_t* state, uint8x8_t luma, int channels, int strength) {
    uint32x4_t random = *state;
    random = veorq_u32(random, vshlq_n_u32(random, 13));
    random = veorq_u32(random, vshrq_n_u32(random, 17));
    *state = veorq_u32(random, vshlq_n_u32(random, 5));

    // The difference of two uniform samples gives symmetric, triangular noise.
    uint8x16_t bytes = vreinterpretq_u8_u32(*state);
    int16x8_t noise = vreinterpretq_s16_u16(vsubl_u8(vget_low_u8(bytes), vget_high_u8(bytes)));
    uint8x8_t distance = channels == 1
        ? vmin_u8(vqsub_u8(luma, vdup_n_u8(16)), vqsub_u8(vdup_n_u8(235), luma))
        : vmin_u8(luma, vmvn_u8(luma));
    // Taper the amount to zero near black and white.
    uint16x8_t tone_strength = vrshrq_n_u16(vmull_u8(distance, vdup_n_u8((uint8_t)(strength * 2))), 8);
    uint16x8_t magnitude = vreinterpretq_u16_s16(vabsq_s16(noise));
    int16x8_t amount = vreinterpretq_s16_u16(vrshrq_n_u16(vmulq_u16(magnitude, tone_strength), 8));
    return vbslq_s16(vcltq_s16(noise, vdupq_n_s16(0)), vnegq_s16(amount), amount);
}

static inline void grain_jpeg_pixels(uint8_t* pixels, int channels, int strength, uint32x4_t* state) {
    if (channels == 1) {
        uint8x8_t luma = vld1_u8(pixels);
        int16x8_t delta = jpeg_grain_delta(state, luma, channels, strength);
        vst1_u8(pixels, vqmovun_s16(vaddq_s16(delta, vreinterpretq_s16_u16(vmovl_u8(luma)))));
        return;
    }

    uint8x8x4_t rgb;
    if (channels == 3) {
        uint8x8x3_t packed = vld3_u8(pixels);
        rgb = (uint8x8x4_t){{packed.val[0], packed.val[1], packed.val[2], vdup_n_u8(0)}};
    } else {
        rgb = vld4_u8(pixels);
    }
    uint8x8_t luma = rgb_luma8(rgb.val[0], rgb.val[1], rgb.val[2]);
    int16x8_t delta = jpeg_grain_delta(state, luma, channels, strength);
    uint8x8_t low = vmin_u8(rgb.val[0], vmin_u8(rgb.val[1], rgb.val[2]));
    uint8x8_t high = vmax_u8(rgb.val[0], vmax_u8(rgb.val[1], rgb.val[2]));
    // Limit both signs equally so clipping cannot shift the average color.
    int16x8_t room = vreinterpretq_s16_u16(vmovl_u8(vmin_u8(low, vmvn_u8(high))));
    delta = vmaxq_s16(vnegq_s16(room), vminq_s16(delta, room));
    for (int c = 0; c < 3; c++) {
        rgb.val[c] = vqmovun_s16(vaddq_s16(delta, vreinterpretq_s16_u16(vmovl_u8(rgb.val[c]))));
    }
    if (channels == 3) {
        uint8x8x3_t packed = {{rgb.val[0], rgb.val[1], rgb.val[2]}};
        vst3_u8(pixels, packed);
    } else {
        vst4_u8(pixels, rgb);
    }
}

static void add_jpeg_grain(uint8_t* data, int width, int height, int channels, int stride, int strength) {
    uint32_t seed[4];
    arc4random_buf(seed, sizeof(seed));
    uint32x4_t state = vorrq_u32(vld1q_u32(seed), vdupq_n_u32(1));

    for (int y = 0; y < height; y++) {
        uint8_t* row = data + (size_t)y * stride;
        int x = 0;
        for (; x <= width - 8; x += 8) {
            grain_jpeg_pixels(row + (size_t)x * channels, channels, strength, &state);
        }
        if (x < width) {
            uint8_t tail[8 * 4] = {0};
            uint8_t* pixels = row + (size_t)x * channels;
            size_t size = (size_t)(width - x) * channels;
            memcpy(tail, pixels, size);
            grain_jpeg_pixels(tail, channels, strength, &state);
            memcpy(pixels, tail, size);
        }
    }
}

static void finish_jpeg(jlong ptr, jint width, jint height, jint channels, jint stride,
                        jfloat sharpness, jfloat grain, jint nr_mode) {
    if (!ptr || width <= 0 || height <= 0 || stride <= 0 ||
        (channels != 1 && channels != 3 && channels != 4) || width > stride / channels) return;
    uint8_t* pixels = (uint8_t*)(uintptr_t)ptr;
    int edge_strength = (int)roundf((1.0f - fminf(fmaxf(sharpness, 0.0f), 1.5f)) * 128.0f);
    if ((edge_strength || nr_mode == 0 || nr_mode == 1) && width >= 3 && height >= 3) {
        adjust_jpeg_edges(pixels, width, height, channels, stride, edge_strength, nr_mode);
    }
    int grain_strength = grain >= 2.5f ? 20 : grain >= 1.5f ? 12 : grain >= 0.5f ? 6 : 0;
    if (grain_strength) {
        add_jpeg_grain(pixels, width, height, channels, stride, grain_strength);
    }
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeFinishJpeg(
    JNIEnv* env, jclass clazz, jlong ptr, jint width, jint height, jint channels, jint stride,
    jfloat sharpness, jfloat grain) {
    (void)env; (void)clazz;
    finish_jpeg(ptr, width, height, channels, stride, sharpness, grain, 2);
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeFinishPhotoJpeg(
    JNIEnv* env, jclass clazz, jlong ptr, jint width, jint height, jint channels, jint stride,
    jfloat sharpness, jfloat grain, jboolean denoise) {
    (void)env; (void)clazz;
    finish_jpeg(ptr, width, height, channels, stride, sharpness, grain, denoise ? 1 : 2);
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeFinishPhotoJpegNr(
    JNIEnv* env, jclass clazz, jlong ptr, jint width, jint height, jint channels, jint stride,
    jfloat sharpness, jfloat grain, jint nr_mode) {
    (void)env; (void)clazz;
    finish_jpeg(ptr, width, height, channels, stride, sharpness, grain, nr_mode);
}

// Map upright display coordinates to JPEG source coordinates using EXIF orientation.
static inline void timestamp_source_pixel(int orientation, int width, int height,
                                          int x, int y, int* source_x, int* source_y) {
    switch (orientation) {
        case 2: *source_x = width - 1 - x; *source_y = y; break;
        case 3: *source_x = width - 1 - x; *source_y = height - 1 - y; break;
        case 4: *source_x = x; *source_y = height - 1 - y; break;
        case 5: *source_x = y; *source_y = x; break;
        case 6: *source_x = y; *source_y = height - 1 - x; break;
        case 7: *source_x = width - 1 - y; *source_y = height - 1 - x; break;
        case 8: *source_x = width - 1 - y; *source_y = x; break;
        default: *source_x = x; *source_y = y; break;
    }
}

static inline uint8_t timestamp_blend(uint8_t original, int target, int alpha) {
    return (uint8_t)((original * (255 - alpha) + target * alpha + 127) / 255);
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomtePhotoTimestamp_blend(
    JNIEnv* env, jclass clazz, jlong ptr, jint width, jint height, jint channels, jint stride,
    jlong chroma_ptr, jint chroma_stride, jint orientation, jint inset, jbyteArray mask,
    jint mask_width, jint mask_height, jint mask_stride) {
    (void)clazz;
    if (!ptr || width <= 0 || height <= 0 || inset < 0 || orientation < 1 || orientation > 8 ||
        (channels != 1 && channels != 3 && channels != 4) || width > stride / channels ||
        !mask || mask_width <= 0 || mask_height <= 0 || mask_stride < mask_width ||
        mask_height > (*env)->GetArrayLength(env, mask) / mask_stride) return;

    int display_width = orientation >= 5 ? height : width;
    int display_height = orientation >= 5 ? width : height;
    if (mask_width > display_width - inset || mask_height > display_height - inset) return;
    int top = display_height - inset - mask_height;
    uint8_t* pixels = (uint8_t*)(uintptr_t)ptr;
    uint8_t* chroma = (uint8_t*)(uintptr_t)chroma_ptr;
    if (channels != 1 || chroma_stride / 2 < width / 2 + width % 2) chroma = NULL;

    uint64_t luma_sum = 0;
    uint64_t samples = 0;
    for (int row = 0; row < mask_height; row += 4) {
        for (int column = 0; column < mask_width; column += 4) {
            int x, y;
            timestamp_source_pixel(orientation, width, height, inset + column, top + row, &x, &y);
            const uint8_t* pixel = pixels + (size_t)y * stride + (size_t)x * channels;
            luma_sum += channels == 1 ? *pixel : (77 * pixel[0] + 150 * pixel[1] + 29 * pixel[2]) >> 8;
            samples++;
        }
    }
    int color = luma_sum >= 128 * samples ? 0 : 255;
    const uint8_t* alpha_mask = (const uint8_t*)(*env)->GetByteArrayElements(env, mask, NULL);
    if (!alpha_mask) return;
    for (int row = 0; row < mask_height; row++) {
        for (int column = 0; column < mask_width; column++) {
            int alpha = alpha_mask[(size_t)row * mask_stride + column];
            if (alpha == 0) continue;
            int x, y;
            timestamp_source_pixel(orientation, width, height, inset + column, top + row, &x, &y);
            uint8_t* pixel = pixels + (size_t)y * stride + (size_t)x * channels;
            pixel[0] = timestamp_blend(pixel[0], color, alpha);
            if (channels > 1) {
                pixel[1] = timestamp_blend(pixel[1], color, alpha);
                pixel[2] = timestamp_blend(pixel[2], color, alpha);
            } else if (chroma && ((x | y) & 1) == 0) {
                uint8_t* uv = chroma + (size_t)(y / 2) * chroma_stride + x;
                uv[0] = timestamp_blend(uv[0], 128, alpha);
                uv[1] = timestamp_blend(uv[1], 128, alpha);
            }
        }
    }
    (*env)->ReleaseByteArrayElements(env, mask, (jbyte*)alpha_mask, JNI_ABORT);
}

// -----------------------------------------------------------------------------
// Front Camera Backlight / Melanin Revival & Apple iPhone Skin Tone Engine
// -----------------------------------------------------------------------------
static uint8_t s_selfie_luma_lut[256];
static int s_selfie_lut_inited = 0;

static inline uint8_t clamp_u8_fast(int v) {
    if (v < 0) return 0;
    if (v > 255) return 255;
    return (uint8_t)v;
}

static void init_selfie_luma_lut(void) {
    if (s_selfie_lut_inited) return;
    for (int y = 0; y < 256; y++) {
        // Gentle shadow-toe lift strictly for dark underexposed backlit regions (y in [1..110]),
        // leaving midtones and highlights (y >= 110) 100% untouched so contrast and color saturation stay rich.
        float lift = 0.0f;
        if (y > 0 && y < 110) {
            float norm = (float)y / 110.0f; // 0..1
            lift = 3.0f * sinf(norm * 3.14159265f);
        }
        int new_y = (int)roundf((float)y + lift);
        if (new_y < 0) new_y = 0;
        if (new_y > 255) new_y = 255;
        s_selfie_luma_lut[y] = (uint8_t)new_y;
    }
    s_selfie_lut_inited = 1;
}

static void grade_front_backlight_raster(uint8_t* data, uint32_t width, uint32_t height, uint32_t channels, uint32_t stride) {
    if (!data || width == 0 || height == 0 || (channels != 3 && channels != 4) || stride == 0) return;
    init_selfie_luma_lut();

    for (uint32_t y = 0; y < height; y++) {
        uint8_t* row = data + y * stride;
        for (uint32_t x = 0; x < width; x++) {
            uint8_t* pix = row + x * channels;
            int r = pix[0];
            int g = pix[1];
            int b = pix[2];

            int luma = (r * 77 + g * 150 + b * 29) >> 8;
            int luma_lifted = (int)s_selfie_luma_lut[luma];

            // Detect dark backlit-ashy skin shadows vs normal skin vs general scene pixels
            int is_ashy_skin = (luma >= 25 && luma <= 145 && r >= (g - 6) && g >= (b - 16) && b <= (r + 10) && (abs(r - g) + abs(g - b)) < 48 && (r - luma) <= 10 && (r - luma) >= -6);

            if (is_ashy_skin) {
                // Gentle dark shadow lift + melanin warmth in collapsed shadows
                if (luma > 0 && luma_lifted != luma) {
                    r = clamp_u8_fast((r * luma_lifted) / luma);
                    g = clamp_u8_fast((g * luma_lifted) / luma);
                    b = clamp_u8_fast((b * luma_lifted) / luma);
                }
                r = clamp_u8_fast(r + 5);
                g = clamp_u8_fast(g + 1);
                b = clamp_u8_fast(b - 2);
            } else {
                // Preserve crisp shadow depth and apply clean chroma vibrance restoration (approx +6% in shadows/midtones,
                // tapering smoothly above Y=185 to avoid highlight clipping)
                int sat_q8 = 272; // ~1.0625x healthy natural color richness
                if (luma > 185) {
                    int hw = 255 - luma; // 70..0
                    sat_q8 = 256 + ((16 * hw) / 70);
                }
                r = clamp_u8_fast(luma_lifted + (((r - luma) * sat_q8) >> 8));
                g = clamp_u8_fast(luma_lifted + (((g - luma) * sat_q8) >> 8));
                b = clamp_u8_fast(luma_lifted + (((b - luma) * sat_q8) >> 8));
            }

            // Filmic Highlight Soft Shoulder for strong background light sources (sun, window, lamps)
            if (luma > 225) {
                if (r > 235) r = 235 + (((r - 235) * 13) / 20);
                if (g > 235) g = 235 + (((g - 235) * 13) / 20);
                if (b > 235) b = 235 + (((b - 235) * 13) / 20);
            }

            pix[0] = (uint8_t)r;
            pix[1] = (uint8_t)g;
            pix[2] = (uint8_t)b;
        }
    }
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeProcessFrontBacklightImage(
    JNIEnv *env, jclass clazz, jlong dataPtr, jint width, jint height, jint channels, jint stride) {
    (void)env; (void)clazz;
    if (dataPtr == 0 || width <= 0 || height <= 0 || (channels != 3 && channels != 4) || stride <= 0) {
        LOGE("nativeProcessFrontBacklightImage: invalid arguments (ptr=0x%lx, w=%d, h=%d, ch=%d, stride=%d)",
             (unsigned long)dataPtr, width, height, channels, stride);
        return;
    }

    LOGI("ProPatcher: Applying Front Camera Backlight / Apple Skin Tone Grading: %dx%d (%d channels, stride=%d)",
         width, height, channels, stride);

    grade_front_backlight_raster((uint8_t*)dataPtr, (uint32_t)width, (uint32_t)height, (uint32_t)channels, (uint32_t)stride);
}





JNIEXPORT jfloat JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeGetAeExposureCompensation(
    JNIEnv *env, jclass clazz, jlong ae_ptr) {
    (void)env; (void)clazz;
    if (ae_ptr == 0) return 0.0f;
    const float *ptr = (const float *)(uintptr_t)(ae_ptr + 0x3c);
    return *ptr;
}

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
#include <android/log.h>
#include <android/hardware_buffer.h>
#include <android/hardware_buffer_jni.h>
#include <arm_neon.h>

#define LOG_TAG "ProPatcher"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

static volatile int s_grain_enabled = 0;

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeSetGrainEnabled(
    JNIEnv *env, jclass clazz, jboolean enabled) {
    (void)env; (void)clazz;
    s_grain_enabled = (enabled == JNI_TRUE) ? 1 : 0;
    LOGI("ProPatcher: Film Grain state set to %s", s_grain_enabled ? "ENABLED" : "DISABLED");
}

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
} LookProfile;

// Calibrated 1:1 profiles corresponding to Google Camera's 13 Look classes:
// 0: Original (Default) -> passthrough
// 1: Natural (Class qvb) -> natural colors & relaxed details
// 2: Minimal (Class qva) -> organic muted desaturation, lifted shadows
// 3: Shadows (Class qvf) -> deep dramatic shadows, cool shadow tone (toned down from 1.35x to 1.18x)
// 4: Vanilla (Class qvc) -> "orange", warm creamy highlights, golden glow
// 5: Digi (Class quy)    -> "digicam", vivid retro-digital punch (toned down from 1.25x to 1.14x)
// 6: Black Tie (Class quw)-> pure fine-art monochrome (toned down from 1.45x to 1.26x for Leica-style roll-off)
// 7: Dijon (Class qvi)   -> "yellow_green_faded", vintage 70s mustard fade
// 8: Buffalo (Class qvg) -> "unflat", rugged bronze textural contrast (toned down from 1.26x to 1.15x)
// 9: Flat (Class qvd)    -> "pesto", cinematic log, lifted blacks, muted (refined log curve)
// 10: Classic (Class qve)-> "portra", Kodak Portra 400 golden film tones
// 11: Editorial (Class quz)-> "kodachrome", refined magazine contrast (toned down from 1.30x/1.20x to 1.16x/1.10x)
// 12: Velvet (Class qvh) -> "velvia", Fuji Velvia rich filmic pop (toned down from 1.25x/1.40x to 1.12x/1.18x)
static const LookProfile s_look_profiles[13] = {
    { 1.00f, 0.0f, 1.0f, 1.00f, 0.0f, 0.0f, 0 },                              // 0: Original
    { 1.02f, 0.0f, 1.0f, 1.02f, 0.0f, 0.0f, 0 },                              // 1: Natural (qvb)
    { 0.92f, 12.0f/255.0f, 248.0f/255.0f, 0.72f, 0.0f, 0.0f, 0 },             // 2: Minimal (qva)
    { 1.18f, 5.0f/255.0f, 252.0f/255.0f, 1.04f, +2.5f, -1.5f, 0 },            // 3: Shadows (qvf)
    { 0.98f, 4.0f/255.0f, 252.0f/255.0f, 1.05f, -4.0f, +3.0f, 0 },            // 4: Vanilla (qvc)
    { 1.14f, 2.0f/255.0f, 253.0f/255.0f, 1.14f, +3.0f, -1.5f, 0 },            // 5: Digi (quy)
    { 1.26f, 0.0f, 1.0f, 0.00f, 0.0f, 0.0f, 1 },                              // 6: Black Tie (quw)
    { 0.95f, 12.0f/255.0f, 245.0f/255.0f, 1.03f, -4.5f, -2.0f, 0 },           // 7: Dijon (qvi)
    { 1.15f, 2.0f/255.0f, 252.0f/255.0f, 1.08f, -3.0f, +3.5f, 0 },            // 8: Buffalo (qvg)
    { 0.86f, 18.0f/255.0f, 238.0f/255.0f, 0.70f, 0.0f, 0.0f, 0 },             // 9: Flat (qvd)
    { 1.06f, 6.0f/255.0f, 250.0f/255.0f, 1.02f, -2.5f, +2.5f, 0 },            // 10: Classic (qve)
    { 1.16f, 0.0f, 1.0f, 1.10f, +1.5f, +2.5f, 0 },                            // 11: Editorial (quz)
    { 1.12f, 2.0f/255.0f, 252.0f/255.0f, 1.18f, 0.0f, +2.0f, 0 }              // 12: Velvet (qvh)
};

static uint8_t s_lut_y[13][256];
static uint8_t s_lut_u[13][256];
static uint8_t s_lut_v[13][256];
static int s_luts_initialized = 0;

static int8_t s_noise_table[512];

static void init_look_luts(void) {
    if (s_luts_initialized) return;

    // Initialize 512-byte cyclic Gaussian/film noise pattern
    uint32_t s = 0x19385721;
    for (int i = 0; i < 512; i++) {
        s ^= s << 13; s ^= s >> 17; s ^= s << 5;
        s_noise_table[i] = (int8_t)((s & 0x1F) - 16); // [-16, 15]
    }

    for (int id = 0; id < 13; id++) {
        const LookProfile* p = &s_look_profiles[id];
        
        // 1. Build Y (Luma) Tone Curve with continuous smooth sigmoid
        for (int i = 0; i < 256; i++) {
            if (id == 0) {
                s_lut_y[id][i] = (uint8_t)i;
                continue;
            }
            float x = (float)i / 255.0f;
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
            int val = (int)roundf(y_out * 255.0f);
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

static float s_ft_contrast = 0.0f;
static float s_ft_shadows = 0.0f;
static float s_ft_highlights = 0.0f;
static float s_ft_vibrance = 0.0f;
static float s_ft_tint = 0.0f;
static float s_ft_warmth = 0.0f;
static float s_ft_sharpness = 1.0f;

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
static float s_last_c = -999.0f, s_last_s = -999.0f, s_last_h = -999.0f, s_last_v = -999.0f, s_last_t = -999.0f, s_last_w = -999.0f, s_last_sh = -999.0f;
static int s_active_lut_valid = 0;

static void update_active_luts(int lookId) {
    if (s_active_lut_valid && s_active_look_id == lookId &&
        s_last_c == s_ft_contrast && s_last_s == s_ft_shadows &&
        s_last_h == s_ft_highlights && s_last_v == s_ft_vibrance &&
        s_last_t == s_ft_tint && s_last_w == s_ft_warmth &&
        s_last_sh == s_ft_sharpness) {
        return;
    }

    const LookProfile* base_p = (lookId >= 0 && lookId < 13) ? &s_look_profiles[lookId] : &s_look_profiles[0];

    // 1. Contrast: sigmoid exponent adjustment
    float eff_contrast_p = base_p->contrast_p;
    if (s_ft_contrast > 0.0f) {
        eff_contrast_p += s_ft_contrast * 0.55f;
    } else if (s_ft_contrast < 0.0f) {
        eff_contrast_p += s_ft_contrast * 0.40f;
    }
    if (eff_contrast_p < 0.45f) eff_contrast_p = 0.45f;
    if (eff_contrast_p > 2.50f) eff_contrast_p = 2.50f;

    // Build Y (Luma) Tone Curve with continuous photographic zone adjustment
    for (int i = 0; i < 256; i++) {
        float x = (float)i / 255.0f;
        float sig;
        if (x <= 0.0001f) {
            sig = 0.0f;
        } else if (x >= 0.9999f) {
            sig = 1.0f;
        } else {
            float xp = powf(x, eff_contrast_p);
            float omxp = powf(1.0f - x, eff_contrast_p);
            sig = xp / (xp + omxp);
        }
        float y_base = base_p->black_lift + sig * (base_p->white_comp - base_p->black_lift);

        // 2. Shadows photographic bell curve:
        // Adjusts shadow zones (0.0 .. 0.60, peak at 0.30), anchored at 0.0 so deep blacks stay deep black
        float delta_s = 0.0f;
        if (x < 0.60f) {
            float ts = x / 0.60f;
            float ws = 4.0f * ts * (1.0f - ts); // Parabolic bell [0 at x=0, 1.0 at x=0.30, 0 at x=0.60]
            delta_s = s_ft_shadows * 0.28f * ws;
        }

        // 3. Highlights photographic bell curve:
        // Adjusts highlight zones (0.40 .. 1.0, peak at 0.70), anchored at 1.0 so specular whites stay clean
        float delta_h = 0.0f;
        if (x > 0.40f) {
            float th = (x - 0.40f) / 0.60f;
            float wh = 4.0f * th * (1.0f - th); // Parabolic bell [0 at x=0.40, 1.0 at x=0.70, 0 at x=1.0]
            delta_h = -s_ft_highlights * 0.28f * wh;
        }

        float y_out = y_base + delta_s + delta_h;
        if (y_out < 0.0f) y_out = 0.0f;
        if (y_out > 1.0f) y_out = 1.0f;
        s_active_lut_y[i] = clamp_u8((int)roundf(y_out * 255.0f));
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
        eff_saturation *= (1.0f + 0.70f * s_ft_vibrance);
        if (eff_saturation < 0.0f) eff_saturation = 0.0f;
        if (eff_saturation > 2.50f) eff_saturation = 2.50f;
    }

    // 5. Warmth & Tint (Temperature / tint shift)
    // Warmth shifts along Yellow-Amber / Blue axis: +Warmth decreases U (-24), increases V (+12)
    // Tint shifts along Magenta / Green axis: +Tint decreases U (-15) and increases V (+20)
    float eff_shift_u = base_p->shift_u - (s_ft_warmth * 24.0f) - (s_ft_tint * 15.0f);
    float eff_shift_v = base_p->shift_v + (s_ft_warmth * 12.0f) + (s_ft_tint * 20.0f);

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

    // 6. Still-Capture Luma Curve Mapping
    // - For bypassed Looks (2, 5..12): apply the Look's calibrated base tone curve
    //   (s_lut_y[lookId]) cleanly without double-grading fine-tuning sliders (which
    //   TomteMetadata already applies in 16-bit HDR+ RAW).
    // - For Default non-zero Looks (1, 3, 4): preserve calibrated highlight roll-off.
    if (bypassed) {
        s_roll_off_active = 1;
        for (int i = 0; i < 256; i++) {
            s_luma_roll_off[i] = s_lut_y[lookId][i];
        }
    } else if (lookId > 0) {
        s_roll_off_active = 1;
        float peak_pull = 18.0f - (s_ft_highlights * 10.0f);
        if (peak_pull < 4.0f) peak_pull = 4.0f;
        if (peak_pull > 32.0f) peak_pull = 32.0f;

        for (int i = 0; i < 256; i++) {
            if (i <= 120) {
                s_luma_roll_off[i] = (uint8_t)i;
            } else if (i == 255) {
                s_luma_roll_off[i] = 255;
            } else {
                float t = (float)(i - 120) / 135.0f;
                float curve = sinf(3.14159265f * powf(t, 0.75f));
                float pull = peak_pull * curve;
                int val = (int)roundf((float)i - pull);
                s_luma_roll_off[i] = clamp_u8(val);
            }
        }
    } else {
        s_roll_off_active = 0;
        for (int i = 0; i < 256; i++) {
            s_luma_roll_off[i] = (uint8_t)i;
        }
    }

    s_active_look_id = lookId;
    s_last_c = s_ft_contrast;
    s_last_s = s_ft_shadows;
    s_last_h = s_ft_highlights;
    s_last_v = s_ft_vibrance;
    s_last_t = s_ft_tint;
    s_last_w = s_ft_warmth;
    s_last_sh = s_ft_sharpness;
    s_active_lut_valid = 1;
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeSetFineTuning(
    JNIEnv *env, jclass clazz, jfloat contrast, jfloat shadows, jfloat highlights, jfloat vibrance, jfloat tint, jfloat warmth, jfloat sharpness) {
    (void)env; (void)clazz;
    if (s_ft_contrast != contrast || s_ft_shadows != shadows || s_ft_highlights != highlights ||
        s_ft_vibrance != vibrance || s_ft_tint != tint || s_ft_warmth != warmth || s_ft_sharpness != sharpness) {
        s_ft_contrast = contrast;
        s_ft_shadows = shadows;
        s_ft_highlights = highlights;
        s_ft_vibrance = vibrance;
        s_ft_tint = tint;
        s_ft_warmth = warmth;
        s_ft_sharpness = sharpness;
        s_active_lut_valid = 0;
        LOGI("ProPatcher: nativeSetFineTuning: C=%.2f, S=%.2f, H=%.2f, V=%.2f, T=%.2f, W=%.2f, Sh=%.2f",
             contrast, shadows, highlights, vibrance, tint, warmth, sharpness);
    }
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

// Photographic color grading for RGB (3 channels) or RGBA (4 channels) frames with:
// 1. Uniform Saturation Scaling (prevents high-frequency thresholding noise/grain)
// 2. Luminance-Weighted Split-Toning (deep blacks & clean specular whites)
// 3. Optional Film Grain Synthesis
// Note: Base Look tone curves and fine-tuning (Contrast, Shadows, Highlights, Sharpness)
// are applied natively in 16-bit linear RAW space by Gcam's neural HDR+ ISP via TomteMetadata.
// Here we apply fine-tuning chroma shifts (Vibrance, Warmth, Tint) without double-grading tone curves.
static inline void lut_grade_raster(uint8_t* data, uint32_t width, uint32_t height, uint32_t channels, uint32_t stride,
                                    float sat, float shift_u, float shift_v, int is_monochrome) {
    int s_q8 = (int)roundf(sat * 256.0f);
    int s_r = (int)roundf(shift_v * 1.402f);
    int s_g = (int)roundf(-0.344136f * shift_u - 0.714136f * shift_v);
    int s_b = (int)roundf(shift_u * 1.772f);
    int grain_on = s_grain_enabled;

    // Fast neutral bypass: if not monochrome, no grain, chroma is neutral, and no roll-off active
    if (!is_monochrome && !grain_on && s_q8 == 256 && shift_u == 0.0f && shift_v == 0.0f && !s_roll_off_active) {
        return;
    }

    uint8x16x4_t ro0 = vld1q_u8_x4(s_luma_roll_off + 0);
    uint8x16x4_t ro1 = vld1q_u8_x4(s_luma_roll_off + 64);
    uint8x16x4_t ro2 = vld1q_u8_x4(s_luma_roll_off + 128);
    uint8x16x4_t ro3 = vld1q_u8_x4(s_luma_roll_off + 192);

    uint8x16x4_t tw0 = vld1q_u8_x4(s_tint_weight + 0);
    uint8x16x4_t tw1 = vld1q_u8_x4(s_tint_weight + 64);
    uint8x16x4_t tw2 = vld1q_u8_x4(s_tint_weight + 128);
    uint8x16x4_t tw3 = vld1q_u8_x4(s_tint_weight + 192);
    uint8x16x4_t sw0 = vld1q_u8_x4(s_sat_weight + 0);
    uint8x16x4_t sw1 = vld1q_u8_x4(s_sat_weight + 64);
    uint8x16x4_t sw2 = vld1q_u8_x4(s_sat_weight + 128);
    uint8x16x4_t sw3 = vld1q_u8_x4(s_sat_weight + 192);
    uint8x16_t v64 = vdupq_n_u8(64);
    uint8x16_t v128 = vdupq_n_u8(128);
    uint8x16_t v192 = vdupq_n_u8(192);

    int16x8_t v_sq8_base = vdupq_n_s16((int16_t)s_q8);

    for (uint32_t y = 0; y < height; y++) {
        uint8_t* row = data + y * stride;
        uint32_t y_offset = (y * 79) & 0xFF;
        uint32_t x = 0;

        if (grain_on) {
            // Scalar fallback with film grain if explicitly enabled
            if (is_monochrome) {
                for (; x < width; x++) {
                    uint8_t* pix = row + x * channels;
                    uint8_t gray = (uint8_t)((pix[0]*77 + pix[1]*150 + pix[2]*29) >> 8);
                    if (s_roll_off_active) gray = s_luma_roll_off[gray];
                    int n = s_noise_table[(y_offset + x) & 0xFF];
                    int mw = 255 - abs((int)gray * 2 - 255);
                    uint8_t out = clamp_u8((int)gray + ((n * mw) >> 10));
                    pix[0] = out; pix[1] = out; pix[2] = out;
                }
            } else {
                for (; x < width; x++) {
                    uint8_t* pix = row + x * channels;
                    int r = pix[0], g = pix[1], b = pix[2];
                    int luma = (r * 77 + g * 150 + b * 29) >> 8;
                    int luma_target = s_roll_off_active ? s_luma_roll_off[luma] : luma;
                    int eff_sq8 = s_q8;
                    if (eff_sq8 > 256) {
                        eff_sq8 = 256 + (((s_q8 - 256) * (int)s_sat_weight[luma]) >> 8);
                    }
                    int r_sat = luma_target + (((r - luma) * eff_sq8) >> 8);
                    int g_sat = luma_target + (((g - luma) * eff_sq8) >> 8);
                    int b_sat = luma_target + (((b - luma) * eff_sq8) >> 8);
                    int tw = s_tint_weight[luma];
                    int n = s_noise_table[(y_offset + x) & 0xFF];
                    int mw = 255 - abs(luma * 2 - 255);
                    int gr = (n * mw) >> 10;
                    pix[0] = clamp_u8(r_sat + ((s_r * tw) >> 8) + gr);
                    pix[1] = clamp_u8(g_sat + ((s_g * tw) >> 8) + gr);
                    pix[2] = clamp_u8(b_sat + ((s_b * tw) >> 8) + gr);
                }
            }
            continue;
        }

        // High-Speed 128-bit NEON Vector Pipeline (Zero Film Grain - Default 99.9% Captures)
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

                    if (s_roll_off_active) {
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

                    if (s_roll_off_active) {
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
                if (s_roll_off_active) gray = s_luma_roll_off[gray];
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
                if (s_roll_off_active) {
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
                int luma_target = s_roll_off_active ? s_luma_roll_off[luma] : luma;
                int eff_sq8 = s_q8;
                if (eff_sq8 > 256) {
                    eff_sq8 = 256 + (((s_q8 - 256) * (int)s_sat_weight[luma]) >> 8);
                }
                int r_sat = luma_target + (((r - luma) * eff_sq8) >> 8);
                int g_sat = luma_target + (((g - luma) * eff_sq8) >> 8);
                int b_sat = luma_target + (((b - luma) * eff_sq8) >> 8);
                int tw = s_tint_weight[luma];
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
    JNIEnv *env, jclass clazz, jobject hwBuffer, jint lookId) {
    (void)clazz;
    if (!hwBuffer || lookId < 0 || lookId > 12) return;

    int has_fine_tuning = (fabsf(s_ft_contrast) > 0.01f ||
                           fabsf(s_ft_shadows) > 0.01f ||
                           fabsf(s_ft_highlights) > 0.01f ||
                           fabsf(s_ft_vibrance) > 0.01f ||
                           fabsf(s_ft_tint) > 0.01f ||
                           fabsf(s_ft_warmth) > 0.01f ||
                           fabsf(s_ft_sharpness - 1.0f) > 0.02f);

    if (lookId == 0 && !has_fine_tuning) {
        return;
    }

    if (!s_luts_initialized) {
        init_look_luts();
    }

    update_active_luts(lookId);

    const LookProfile* prof = (lookId >= 0 && lookId < 13) ? &s_look_profiles[lookId] : &s_look_profiles[0];
    const uint8_t* lut_y = s_active_lut_y;

    float eff_saturation = prof->saturation;
    if (!prof->is_monochrome) {
        eff_saturation *= (1.0f + 0.70f * s_ft_vibrance);
        if (eff_saturation < 0.0f) eff_saturation = 0.0f;
        if (eff_saturation > 2.50f) eff_saturation = 2.50f;
    }
    int16_t scale_uv = prof->is_monochrome ? 0 : (int16_t)roundf(eff_saturation * 256.0f);
    if (scale_uv < 0) scale_uv = 0;

    float eff_shift_u = prof->shift_u - (s_ft_warmth * 24.0f) - (s_ft_tint * 15.0f);
    float eff_shift_v = prof->shift_v + (s_ft_warmth * 12.0f) + (s_ft_tint * 20.0f);
    int16_t shift_u = (int16_t)roundf(eff_shift_u);
    int16_t shift_v = (int16_t)roundf(eff_shift_v);
    int is_monochrome = prof->is_monochrome;

    AHardwareBuffer* buffer = AHardwareBuffer_fromHardwareBuffer(env, hwBuffer);
    if (!buffer) return;

    AHardwareBuffer_Desc desc;
    AHardwareBuffer_describe(buffer, &desc);

    // Issue #95 Fix: Ignore PiP minimap / Zoom Stabilization preview buffers (< 640x480)
    if (desc.width < 640 || desc.height < 480) {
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
                neon_grade_rgba((uint8_t*)virt, desc.width, desc.height, desc.stride * 4,
                                lut_y, scale_uv, shift_u, shift_v, is_monochrome);
            } else {
                uint32_t y_size = desc.stride * desc.height;
                neon_grade_y((uint8_t*)virt, desc.width, desc.height, desc.stride, lut_y);
                uint8_t* uv_data = (uint8_t*)virt + y_size;
                uint32_t uv_h = desc.height / 2;
                if (is_monochrome) {
                    for (uint32_t y = 0; y < uv_h; y++) {
                        memset(uv_data + y * desc.stride, 128, desc.width);
                    }
                } else {
                    neon_grade_uv_nv12(uv_data, desc.width, uv_h, desc.stride, scale_uv, shift_u, shift_v);
                }
            }
            AHardwareBuffer_unlock(buffer, NULL);
            return;
        }
        return;
    }

    uint32_t width = desc.width;
    uint32_t height = desc.height;

    if (is_rgba) {
        neon_grade_rgba((uint8_t*)planes.planes[0].data, width, height,
                        planes.planes[0].rowStride, lut_y, scale_uv, shift_u, shift_v, is_monochrome);
    } else if (planes.planeCount == 1) {
        uint32_t y_size = planes.planes[0].rowStride * height;
        neon_grade_y((uint8_t*)planes.planes[0].data, width, height,
                     planes.planes[0].rowStride, lut_y);
        uint8_t* uv_data = (uint8_t*)planes.planes[0].data + y_size;
        uint32_t uv_h = (height + 1) / 2;
        if (is_monochrome) {
            for (uint32_t y = 0; y < uv_h; y++) {
                memset(uv_data + y * planes.planes[0].rowStride, 128, width);
            }
        } else {
            neon_grade_uv_nv12(uv_data, width, uv_h, planes.planes[0].rowStride, scale_uv, shift_u, shift_v);
        }
    } else {
        neon_grade_y((uint8_t*)planes.planes[0].data, width, height,
                     planes.planes[0].rowStride, lut_y);

        uint32_t uv_h = (height + 1) / 2;
        int is_interleaved = (planes.planeCount >= 2 && planes.planes[1].pixelStride == 2);
        if (!is_interleaved && planes.planeCount == 2) {
            is_interleaved = 1;
        }

        if (is_interleaved) {
            uint32_t uv_stride = planes.planes[1].rowStride ? planes.planes[1].rowStride : width;
            uint8_t* uv_data = (uint8_t*)planes.planes[1].data;
            int16_t shift_even = shift_u;
            int16_t shift_odd = shift_v;

            if (planes.planeCount >= 3 && planes.planes[2].data && planes.planes[2].data < planes.planes[1].data) {
                uv_data = (uint8_t*)planes.planes[2].data;
                shift_even = shift_v;
                shift_odd = shift_u;
            }

            if (is_monochrome) {
                for (uint32_t y = 0; y < uv_h; y++) {
                    memset(uv_data + y * uv_stride, 128, width);
                }
            } else {
                neon_grade_uv_nv12(uv_data, width, uv_h, uv_stride, scale_uv, shift_even, shift_odd);
            }
        }
    }

    AHardwareBuffer_unlock(buffer, NULL);
}

JNIEXPORT void JNICALL
Java_com_google_android_patch_cameralooks_TomteInitHelper_nativeProcessRasterImage(
    JNIEnv *env, jclass clazz, jlong dataPtr, jint width, jint height, jint channels, jint stride, jint lookId) {
    (void)env; (void)clazz;
    if (dataPtr == 0 || width <= 0 || height <= 0 || (channels != 3 && channels != 4) || stride <= 0) {
        LOGE("nativeProcessRasterImage: invalid arguments (ptr=0x%lx, w=%d, h=%d, ch=%d, stride=%d)",
             (unsigned long)dataPtr, width, height, channels, stride);
        return;
    }

    if (lookId < 0 || lookId > 12) lookId = 0;

    int has_fine_tuning = (fabsf(s_ft_contrast) > 0.01f ||
                           fabsf(s_ft_shadows) > 0.01f ||
                           fabsf(s_ft_highlights) > 0.01f ||
                           fabsf(s_ft_vibrance) > 0.01f ||
                           fabsf(s_ft_tint) > 0.01f ||
                           fabsf(s_ft_warmth) > 0.01f ||
                           fabsf(s_ft_sharpness - 1.0f) > 0.02f);

    if (lookId == 0 && !has_fine_tuning && !s_grain_enabled) {
        return;
    }

    if (!s_luts_initialized) {
        init_look_luts();
    }

    update_active_luts(lookId);

    const LookProfile* prof = (lookId >= 0 && lookId < 13) ? &s_look_profiles[lookId] : &s_look_profiles[0];
    int is_monochrome = prof->is_monochrome;

    float sat = s_active_saturation;
    float shift_u = s_active_shift_u;
    float shift_v = s_active_shift_v;

    LOGI("ProPatcher: Grading Captured Photo: %dx%d (%d channels, stride=%d), Look=%d, Mono=%d, Sat=%.2f, U_shift=%.1f, V_shift=%.1f",
         width, height, channels, stride, lookId, is_monochrome, sat, shift_u, shift_v);

    lut_grade_raster((uint8_t*)dataPtr, (uint32_t)width, (uint32_t)height, (uint32_t)channels, (uint32_t)stride,
                     sat, shift_u, shift_v, is_monochrome);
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
        // Luminance lift: in backlit scenes, faces are underexposed into y in [25..150].
        // We lift shadow/lower-midtones smoothly with an asymmetrical bell curve:
        // y = 0: lift = 0 (deep blacks preserved)
        // y in [1..25]: subtle smooth toe lift 0..+1
        // y in [25..130]: sculpted subtle lift up to +6 (peak around y=75-85)
        // y in [130..195]: smooth taper back to 0
        // y in [195..255]: 0 (highlights stay clean)
        // Moderated from +18 to +6 to eliminate artificial overbrightening while maintaining shadow legibility
        float lift = 0.0f;
        if (y > 0 && y < 200) {
            float norm = (float)y / 200.0f; // 0..1
            lift = 6.0f * sinf(norm * 3.14159265f);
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
            if (luma > 0) {
                int luma_lifted = (int)s_selfie_luma_lut[luma];
                if (luma_lifted != luma) {
                    r = clamp_u8_fast((r * luma_lifted) / luma);
                    g = clamp_u8_fast((g * luma_lifted) / luma);
                    b = clamp_u8_fast((b * luma_lifted) / luma);
                    luma = luma_lifted;
                }
            }

            // Detect skin tones or backlit-damaged ashy skin
            int is_ashy_skin = (luma >= 25 && luma <= 175 && r >= (g - 6) && g >= (b - 16) && b <= (r + 10) && (abs(r - g) + abs(g - b)) < 52 && (r - luma) <= 12 && (r - luma) >= -6);

            if (is_ashy_skin) {
                // Melanin Revival: gently restore natural hemoglobin/melanin perfusion in collapsed shadows
                // Moderated from (R+16, G+4, B-8) down to (R+7, G+2, B-3) to eliminate unnatural orange/warm cast
                r = clamp_u8_fast(r + 7);
                g = clamp_u8_fast(g + 2);
                b = clamp_u8_fast(b - 3);
            } else {
                int is_normal_skin = (luma >= 25 && luma <= 235 && r > g && g >= (b - 15) && (r - luma) >= 2 && (b - luma) <= 15);
                if (is_normal_skin) {
                    // Natural Warm Memory Color Target:
                    // Subtle, healthy tone without oversaturating or casting orange
                    int r_sat = luma + (((r - luma) * 266) >> 8); // subtle ~3.9% chroma expansion
                    int g_sat = luma + (((g - luma) * 260) >> 8);
                    int b_sat = luma + (((b - luma) * 252) >> 8);
                    r = clamp_u8_fast(r_sat + 1);
                    g = clamp_u8_fast(g_sat);
                    b = clamp_u8_fast(b_sat - 1);
                }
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

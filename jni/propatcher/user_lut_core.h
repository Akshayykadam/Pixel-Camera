#ifndef USER_LUT_CORE_H
#define USER_LUT_CORE_H

#include <math.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#define USER_LUT_BASE_ID 100
#define MAX_USER_LUTS 20
#define USER_LUT_MIN_SIZE 2
#define USER_LUT_MAX_SIZE 65

typedef struct {
    int valid;
    int size;
    float domain_min[3];
    float domain_max[3];
    float intensity;
    float halation;
    float fade;
    float vignette;
    uint32_t generation;
    uint16_t* q15_rgb;        /* size^3 * 3 values in [0, 65280] (255 * 256) */
    uint8_t* atlas_rgba;      /* Fallback 2D atlas: (atlas_cols * size) * (atlas_rows * size) * 4 */
    uint16_t* cube_rgba_f16;  /* ES 3.0 3D texture: size^3 * 4 IEEE-754 binary16 values */
    int atlas_cols;
    int atlas_rows;
} UserLutSlot;

typedef struct {
    int idx0[3][256];
    int frac_q8[3][256];
} UserLutTables;

static inline int is_user_lut_id(int look_id) {
    return look_id >= USER_LUT_BASE_ID && look_id < (USER_LUT_BASE_ID + MAX_USER_LUTS);
}

static inline int is_supported_look_id(int look_id) {
    return (look_id >= 0 && look_id <= 12) || is_user_lut_id(look_id);
}

static inline float clamp01_f(float v) {
    if (v < 0.0f) return 0.0f;
    if (v > 1.0f) return 1.0f;
    return v;
}

static inline uint8_t lut_clamp_u8(int v) {
    if (v < 0) return 0;
    if (v > 255) return 255;
    return (uint8_t)v;
}

/* Convert float in [0, 1] (or finite positive) to IEEE-754 binary16. */
static inline uint16_t lut_float_to_f16(float value) {
    if (!(value > 0.0f)) return 0u;
    if (value >= 65504.0f) return 0x7BFFu;
    uint32_t bits = 0;
    memcpy(&bits, &value, sizeof(bits));
    uint32_t sign = (bits >> 16) & 0x8000u;
    int32_t exp = (int32_t)((bits >> 23) & 0xFFu) - 127 + 15;
    uint32_t mant = bits & 0x7FFFFFu;
    if (exp <= 0) {
        if (exp < -10) return (uint16_t)sign;
        mant = (mant | 0x800000u) >> (1 - exp);
        return (uint16_t)(sign | ((mant + 0x1000u) >> 13));
    }
    if (exp >= 31) {
        return (uint16_t)(sign | 0x7BFFu);
    }
    uint32_t rounded = (mant + 0x1000u);
    if (rounded >= 0x800000u) {
        rounded = 0;
        exp++;
        if (exp >= 31) return (uint16_t)(sign | 0x7BFFu);
    }
    return (uint16_t)(sign | ((uint32_t)exp << 10) | (rounded >> 13));
}

/* Ordered 4x4 Bayer bias in [8, 248] with exact zero-mean offset (128).
 * Any exact integer (x * 256) yields ((x * 256 + bias) >> 8) == x, so
 * identity/flat stops never acquire dither noise while gradients smooth out. */
static inline int user_lut_bayer4_bias_q8(uint32_t x, uint32_t y) {
    static const uint8_t kBayer4[16] = {
         0,  8,  2, 10,
        12,  4, 14,  6,
         3, 11,  1,  9,
        15,  7, 13,  5
    };
    return (int)kBayer4[((y & 3u) << 2) | (x & 3u)] * 16 + 8;
}

static inline float user_lut_bayer4_unit(uint32_t x, uint32_t y) {
    static const uint8_t kBayer4[16] = {
         0,  8,  2, 10,
        12,  4, 14,  6,
         3, 11,  1,  9,
        15,  7, 13,  5
    };
    return ((float)kBayer4[((y & 3u) << 2) | (x & 3u)] + 0.5f) * (1.0f / 16.0f);
}

static inline void free_user_lut_slot(UserLutSlot* slot) {
    if (!slot) return;
    free(slot->q15_rgb);
    free(slot->atlas_rgba);
    free(slot->cube_rgba_f16);
    slot->q15_rgb = NULL;
    slot->atlas_rgba = NULL;
    slot->cube_rgba_f16 = NULL;
    slot->valid = 0;
    slot->size = 0;
    slot->halation = 0.0f;
    slot->fade = 0.0f;
    slot->vignette = 0.0f;
    slot->atlas_cols = 0;
    slot->atlas_rows = 0;
}

static int populate_user_lut_slot(UserLutSlot* slot,
                                  int size,
                                  const float dom_min[3],
                                  const float dom_max[3],
                                  float intensity,
                                  const float* rgb_data,
                                  uint32_t next_gen) {
    if (!slot || !rgb_data || size < USER_LUT_MIN_SIZE || size > USER_LUT_MAX_SIZE) {
        return 0;
    }

    const size_t n = (size_t)size;
    const size_t total_entries = n * n * n;
    uint16_t* q15 = (uint16_t*)malloc(total_entries * 3 * sizeof(uint16_t));
    if (!q15) return 0;

    uint16_t* f16_cube = (uint16_t*)malloc(total_entries * 4 * sizeof(uint16_t));
    if (!f16_cube) {
        free(q15);
        return 0;
    }

    int cols = (int)ceilf(sqrtf((float)size));
    if (cols < 1) cols = 1;
    int rows = (size + cols - 1) / cols;
    const size_t atlas_w = (size_t)cols * n;
    const size_t atlas_h = (size_t)rows * n;
    uint8_t* atlas = (uint8_t*)calloc(atlas_w * atlas_h, 4);
    if (!atlas) {
        free(f16_cube);
        free(q15);
        return 0;
    }

    const uint16_t one_f16 = 0x3C00u; /* 1.0 in binary16 */
    for (size_t i = 0; i < total_entries; i++) {
        const size_t s3 = i * 3;
        const size_t s4 = i * 4;
        for (int c = 0; c < 3; c++) {
            float v = clamp01_f(rgb_data[s3 + (size_t)c]);
            long scaled = lroundf(v * 65280.0f);
            if (scaled < 0) scaled = 0;
            if (scaled > 65280) scaled = 65280;
            q15[s3 + (size_t)c] = (uint16_t)scaled;
            f16_cube[s4 + (size_t)c] = lut_float_to_f16(v);
        }
        f16_cube[s4 + 3] = one_f16;
    }

    for (int b = 0; b < size; b++) {
        const size_t tile_x = (size_t)(b % cols) * n;
        const size_t tile_y = (size_t)(b / cols) * n;
        for (int g = 0; g < size; g++) {
            for (int r = 0; r < size; r++) {
                const size_t src_idx = (((size_t)b * n + (size_t)g) * n + (size_t)r) * 3;
                const size_t dst_idx = ((tile_y + (size_t)g) * atlas_w + (tile_x + (size_t)r)) * 4;
                atlas[dst_idx + 0] = (uint8_t)((q15[src_idx + 0] + 128) >> 8);
                atlas[dst_idx + 1] = (uint8_t)((q15[src_idx + 1] + 128) >> 8);
                atlas[dst_idx + 2] = (uint8_t)((q15[src_idx + 2] + 128) >> 8);
                atlas[dst_idx + 3] = 255;
            }
        }
    }

    free_user_lut_slot(slot);
    slot->valid = 1;
    slot->size = size;
    for (int c = 0; c < 3; c++) {
        slot->domain_min[c] = dom_min ? dom_min[c] : 0.0f;
        float dmax = dom_max ? dom_max[c] : 1.0f;
        if (fabsf(dmax - slot->domain_min[c]) < 1e-5f) {
            dmax = slot->domain_min[c] + 1.0f;
        }
        slot->domain_max[c] = dmax;
    }
    slot->intensity = clamp01_f(intensity);
    slot->generation = next_gen;
    slot->q15_rgb = q15;
    slot->atlas_rgba = atlas;
    slot->cube_rgba_f16 = f16_cube;
    slot->atlas_cols = cols;
    slot->atlas_rows = rows;
    return 1;
}

static void user_lut_build_tables(const UserLutSlot* slot, UserLutTables* tables) {
    const int max_i = slot->size - 1;
    for (int c = 0; c < 3; c++) {
        const float dmin = slot->domain_min[c];
        const float inv_range = 1.0f / fmaxf(slot->domain_max[c] - dmin, 1e-5f);
        for (int v = 0; v < 256; v++) {
            float norm = clamp01_f(((float)v / 255.0f - dmin) * inv_range);
            float coord = norm * (float)max_i;
            int i0 = (int)floorf(coord);
            if (i0 < 0) i0 = 0;
            if (i0 > slot->size - 2) i0 = slot->size - 2;
            int f = (int)lroundf((coord - (float)i0) * 256.0f);
            if (f < 0) f = 0;
            if (f > 256) f = 256;
            tables->idx0[c][v] = i0;
            tables->frac_q8[c][v] = f;
        }
    }
}

static inline void user_lut_tetra_simplex_q8(const UserLutSlot* slot,
                                             int r0, int g0, int b0,
                                             int dr, int dg, int db,
                                             const uint16_t** p0_out,
                                             const uint16_t** pa_out,
                                             const uint16_t** pb_out,
                                             const uint16_t** p3_out,
                                             int* w1_out, int* w2_out, int* w3_out) {
    const size_t stride_g = (size_t)slot->size * 3;
    const size_t stride_b = (size_t)slot->size * stride_g;
    const uint16_t* p000 = slot->q15_rgb + ((size_t)b0 * stride_b + (size_t)g0 * stride_g + (size_t)r0 * 3);
    const uint16_t* p111 = p000 + stride_b + stride_g + 3;
    const uint16_t* pa;
    const uint16_t* pb;
    int w1, w2, w3;

    if (dr >= dg) {
        if (dg >= db) {
            pa = p000 + 3;                  /* P100 */
            pb = p000 + stride_g + 3;       /* P110 */
            w1 = dr; w2 = dg; w3 = db;
        } else if (dr >= db) {
            pa = p000 + 3;                  /* P100 */
            pb = p000 + stride_b + 3;       /* P101 */
            w1 = dr; w2 = db; w3 = dg;
        } else {
            pa = p000 + stride_b;           /* P001 */
            pb = p000 + stride_b + 3;       /* P101 */
            w1 = db; w2 = dr; w3 = dg;
        }
    } else {
        if (db > dg) {
            pa = p000 + stride_b;           /* P001 */
            pb = p000 + stride_b + stride_g;/* P011 */
            w1 = db; w2 = dg; w3 = dr;
        } else if (db > dr) {
            pa = p000 + stride_g;           /* P010 */
            pb = p000 + stride_b + stride_g;/* P011 */
            w1 = dg; w2 = db; w3 = dr;
        } else {
            pa = p000 + stride_g;           /* P010 */
            pb = p000 + stride_g + 3;       /* P110 */
            w1 = dg; w2 = dr; w3 = db;
        }
    }

    *p0_out = p000;
    *pa_out = pa;
    *pb_out = pb;
    *p3_out = p111;
    *w1_out = w1;
    *w2_out = w2;
    *w3_out = w3;
}

static inline void user_lut_eval_rgb_dither(const UserLutSlot* slot,
                                            const UserLutTables* tables,
                                            int r, int g, int b,
                                            int intensity_q8,
                                            int dither_bias_q8,
                                            uint8_t* out_r, uint8_t* out_g, uint8_t* out_b) {
    const uint16_t *p0, *pa, *pb, *p3;
    int w1, w2, w3;
    user_lut_tetra_simplex_q8(
        slot,
        tables->idx0[0][r], tables->idx0[1][g], tables->idx0[2][b],
        tables->frac_q8[0][r], tables->frac_q8[1][g], tables->frac_q8[2][b],
        &p0, &pa, &pb, &p3, &w1, &w2, &w3);

    const int orig[3] = {r, g, b};
    uint8_t res[3];
    for (int ch = 0; ch < 3; ch++) {
        int c = (p0[ch] << 8) + ((int)pa[ch] - (int)p0[ch]) * w1
                             + ((int)pb[ch] - (int)pa[ch]) * w2
                             + ((int)p3[ch] - (int)pb[ch]) * w3;
        int graded_q8 = (c + 128) >> 8;
        if (intensity_q8 < 256) {
            graded_q8 = (orig[ch] << 8) + (((graded_q8 - (orig[ch] << 8)) * intensity_q8 + 128) >> 8);
        }
        res[ch] = lut_clamp_u8((graded_q8 + dither_bias_q8) >> 8);
    }
    *out_r = res[0];
    *out_g = res[1];
    *out_b = res[2];
}

static inline void user_lut_eval_rgb(const UserLutSlot* slot,
                                     const UserLutTables* tables,
                                     int r, int g, int b,
                                     int intensity_q8,
                                     uint8_t* out_r, uint8_t* out_g, uint8_t* out_b) {
    user_lut_eval_rgb_dither(slot, tables, r, g, b, intensity_q8, 128, out_r, out_g, out_b);
}

/* Continuous floating-point tetrahedral evaluation in [0, 1]^3 using high-precision q15 storage. */
static inline void user_lut_eval_tetra_f32(const UserLutSlot* slot,
                                           float r_in, float g_in, float b_in,
                                           float* out_r, float* out_g, float* out_b) {
    const int n = slot->size;
    const float max_i = (float)(n - 1);
    float nr = clamp01_f((r_in - slot->domain_min[0]) / fmaxf(slot->domain_max[0] - slot->domain_min[0], 1e-5f));
    float ng = clamp01_f((g_in - slot->domain_min[1]) / fmaxf(slot->domain_max[1] - slot->domain_min[1], 1e-5f));
    float nb = clamp01_f((b_in - slot->domain_min[2]) / fmaxf(slot->domain_max[2] - slot->domain_min[2], 1e-5f));

    float cr = nr * max_i;
    float cg = ng * max_i;
    float cb = nb * max_i;
    int r0 = (int)floorf(cr); if (r0 < 0) r0 = 0; if (r0 > n - 2) r0 = n - 2;
    int g0 = (int)floorf(cg); if (g0 < 0) g0 = 0; if (g0 > n - 2) g0 = n - 2;
    int b0 = (int)floorf(cb); if (b0 < 0) b0 = 0; if (b0 > n - 2) b0 = n - 2;
    float dr = cr - (float)r0;
    float dg = cg - (float)g0;
    float db = cb - (float)b0;

    const size_t stride_g = (size_t)n * 3;
    const size_t stride_b = (size_t)n * stride_g;
    const uint16_t* p0 = slot->q15_rgb + ((size_t)b0 * stride_b + (size_t)g0 * stride_g + (size_t)r0 * 3);
    const uint16_t* p3 = p0 + stride_b + stride_g + 3;
    const uint16_t* pa;
    const uint16_t* pb;
    float w1, w2, w3;

    if (dr >= dg) {
        if (dg >= db) {
            pa = p0 + 3; pb = p0 + stride_g + 3; w1 = dr; w2 = dg; w3 = db;
        } else if (dr >= db) {
            pa = p0 + 3; pb = p0 + stride_b + 3; w1 = dr; w2 = db; w3 = dg;
        } else {
            pa = p0 + stride_b; pb = p0 + stride_b + 3; w1 = db; w2 = dr; w3 = dg;
        }
    } else {
        if (db > dg) {
            pa = p0 + stride_b; pb = p0 + stride_b + stride_g; w1 = db; w2 = dg; w3 = dr;
        } else if (db > dr) {
            pa = p0 + stride_g; pb = p0 + stride_b + stride_g; w1 = dg; w2 = db; w3 = dr;
        } else {
            pa = p0 + stride_g; pb = p0 + stride_g + 3; w1 = dg; w2 = dr; w3 = db;
        }
    }

    const float inv_q8 = 1.0f / 65280.0f;
    float v[3];
    for (int ch = 0; ch < 3; ch++) {
        float c0 = (float)p0[ch];
        float ca = (float)pa[ch];
        float cbv = (float)pb[ch];
        float c3 = (float)p3[ch];
        v[ch] = (c0 + (ca - c0) * w1 + (cbv - ca) * w2 + (c3 - cbv) * w3) * inv_q8;
    }
    *out_r = v[0];
    *out_g = v[1];
    *out_b = v[2];
}

static inline void user_lut_grade_rows(const UserLutSlot* slot,
                                const UserLutTables* tables,
                                uint8_t* data,
                                uint32_t width,
                                uint32_t y_start,
                                uint32_t y_end,
                                uint32_t channels,
                                uint32_t stride,
                                int intensity_q8) {
    for (uint32_t y = y_start; y < y_end; y++) {
        uint8_t* px = data + (size_t)y * stride;
        for (uint32_t x = 0; x < width; x++) {
            uint8_t r, g, b;
            int bias = user_lut_bayer4_bias_q8(x, y);
            user_lut_eval_rgb_dither(slot, tables, px[0], px[1], px[2], intensity_q8, bias, &r, &g, &b);
            px[0] = r;
            px[1] = g;
            px[2] = b;
            px += channels;
        }
    }
}

#endif /* USER_LUT_CORE_H */

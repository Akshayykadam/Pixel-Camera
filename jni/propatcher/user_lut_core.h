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
    uint32_t generation;
    uint16_t* q15_rgb;   /* size^3 * 3 values in [0, 65280] (255 * 256) */
    uint8_t* atlas_rgba; /* (atlas_cols * size) * (atlas_rows * size) * 4 */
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

static inline void free_user_lut_slot(UserLutSlot* slot) {
    if (!slot) return;
    free(slot->q15_rgb);
    free(slot->atlas_rgba);
    slot->q15_rgb = NULL;
    slot->atlas_rgba = NULL;
    slot->valid = 0;
    slot->size = 0;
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

    int cols = (int)ceilf(sqrtf((float)size));
    if (cols < 1) cols = 1;
    int rows = (size + cols - 1) / cols;
    const size_t atlas_w = (size_t)cols * n;
    const size_t atlas_h = (size_t)rows * n;
    uint8_t* atlas = (uint8_t*)calloc(atlas_w * atlas_h, 4);
    if (!atlas) {
        free(q15);
        return 0;
    }

    for (size_t i = 0; i < total_entries * 3; i++) {
        float v = clamp01_f(rgb_data[i]);
        long scaled = lroundf(v * 65280.0f);
        if (scaled < 0) scaled = 0;
        if (scaled > 65280) scaled = 65280;
        q15[i] = (uint16_t)scaled;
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

static inline void user_lut_eval_rgb(const UserLutSlot* slot,
                                     const UserLutTables* tables,
                                     int r, int g, int b,
                                     int intensity_q8,
                                     uint8_t* out_r, uint8_t* out_g, uint8_t* out_b) {
    const int n = slot->size;
    const int r0 = tables->idx0[0][r];
    const int g0 = tables->idx0[1][g];
    const int b0 = tables->idx0[2][b];
    const int dr = tables->frac_q8[0][r];
    const int dg = tables->frac_q8[1][g];
    const int db = tables->frac_q8[2][b];

    const size_t stride_g = (size_t)n * 3;
    const size_t stride_b = (size_t)n * stride_g;
    const uint16_t* p000 = slot->q15_rgb + ((size_t)b0 * stride_b + (size_t)g0 * stride_g + (size_t)r0 * 3);
    const uint16_t* p100 = p000 + 3;
    const uint16_t* p010 = p000 + stride_g;
    const uint16_t* p110 = p010 + 3;
    const uint16_t* p001 = p000 + stride_b;
    const uint16_t* p101 = p100 + stride_b;
    const uint16_t* p011 = p010 + stride_b;
    const uint16_t* p111 = p110 + stride_b;

    const int orig[3] = {r, g, b};
    uint8_t res[3];
    for (int ch = 0; ch < 3; ch++) {
        int c00 = ((p000[ch] << 8) + ((int)p100[ch] - (int)p000[ch]) * dr + 128) >> 8;
        int c10 = ((p010[ch] << 8) + ((int)p110[ch] - (int)p010[ch]) * dr + 128) >> 8;
        int c01 = ((p001[ch] << 8) + ((int)p101[ch] - (int)p001[ch]) * dr + 128) >> 8;
        int c11 = ((p011[ch] << 8) + ((int)p111[ch] - (int)p011[ch]) * dr + 128) >> 8;
        int c0 = ((c00 << 8) + (c10 - c00) * dg + 128) >> 8;
        int c1 = ((c01 << 8) + (c11 - c01) * dg + 128) >> 8;
        int c = ((c0 << 8) + (c1 - c0) * db + 128) >> 8;
        int graded = (c + 128) >> 8;
        if (intensity_q8 < 256) {
            graded = ((orig[ch] << 8) + (graded - orig[ch]) * intensity_q8 + 128) >> 8;
        }
        res[ch] = lut_clamp_u8(graded);
    }
    *out_r = res[0];
    *out_g = res[1];
    *out_b = res[2];
}

static void user_lut_grade_rows(const UserLutSlot* slot,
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
            user_lut_eval_rgb(slot, tables, px[0], px[1], px[2], intensity_q8, &r, &g, &b);
            px[0] = r;
            px[1] = g;
            px[2] = b;
            px += channels;
        }
    }
}

#endif /* USER_LUT_CORE_H */

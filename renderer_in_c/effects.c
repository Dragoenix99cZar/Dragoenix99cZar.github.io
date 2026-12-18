#include <stdint.h>

#define WASM_EXPORT __attribute__((visibility("default")))
#define WIDTH 800
#define HEIGHT 600
#define ALPHA_VALUE 2

uint8_t pixel_buffer[WIDTH * HEIGHT * 4];
uint8_t fire_heat[WIDTH * HEIGHT]; // State buffer for Fire simulation

// --- Standalone Math Helpers (No libm needed) ---
static inline float fast_abs(float x) { return x < 0.0f ? -x : x; }

static inline float fast_sinf(float x) {
    const float PI = 3.14159265f;
    const float TWO_PI = 6.28318530f;
    x -= TWO_PI * (int)(x / TWO_PI);
    if (x > PI) x -= TWO_PI;
    else if (x < -PI) x += TWO_PI;
    float y = (1.27323954f * x) - (0.405284735f * x * fast_abs(x));
    return 0.225f * (y * fast_abs(y) - y) + y;
}

static inline float fast_cosf(float x) {
    return fast_sinf(x + 1.57079632f);
}

static inline float fast_sqrtf(float x) {
    if (x <= 0.0f) return 0.0f;
    union { float f; uint32_t i; } u = { x };
    u.i = 0x5f3759df - (u.i >> 1);
    float y = u.f;
    y = y * (1.5f - 0.5f * x * y * y);
    return x * y;
}

static inline float fast_atan2f(float y, float x) {
    const float PI = 3.14159265f;
    const float HALF_PI = 1.57079632f;
    if (x == 0.0f) return (y > 0.0f) ? HALF_PI : (y < 0.0f ? -HALF_PI : 0.0f);
    float z = y / x;
    float abs_z = fast_abs(z);
    float atan = (abs_z < 1.0f)
        ? z / (1.0f + 0.28f * z * z)
        : (z > 0.0f ? HALF_PI : -HALF_PI) - z / (z * z + 0.28f);
    if (x < 0.0f) return (y >= 0.0f) ? atan + PI : atan - PI;
    return atan;
}

static uint32_t rng_state = 123456789;
static inline uint32_t fast_rand(void) {
    rng_state ^= rng_state << 13;
    rng_state ^= rng_state >> 17;
    rng_state ^= rng_state << 5;
    return rng_state;
}

// --- Effect 0: Classic Plasma ---
static void render_plasma(int frame) {
    float time = frame * 0.03f;
    uint8_t blue = (uint8_t)(fast_sinf(time) * 127.0f + 128.0f);

    for (int y = 0; y < HEIGHT; y++) {
        float ny = (y / (float)HEIGHT) * 2.0f - 1.0f;
        float wave2 = fast_cosf(ny * 4.0f - time);
        for (int x = 0; x < WIDTH; x++) {
            int idx = (y * WIDTH + x) * 4;
            float nx = (x / (float)WIDTH) * 2.0f - 1.0f;
            float wave1 = fast_sinf(nx * 4.0f + time);
            float wave3 = fast_sinf((nx + ny) * 2.0f + time * 1.5f);
            float factor = ((wave1 + wave2 + wave3) / 3.0f + 1.0f) * 0.5f;

            pixel_buffer[idx + 0] = (uint8_t)(factor * 255.0f);
            pixel_buffer[idx + 1] = (uint8_t)((1.0f - factor) * 255.0f);
            pixel_buffer[idx + 2] = blue;
            pixel_buffer[idx + 3] = ALPHA_VALUE;
        }
    }
}

// --- Effect 1: Hypnotic Tunnel Vortex ---
static void render_tunnel(int frame) {
    float time = frame * 0.04f;
    float cx = fast_sinf(time * 0.7f) * 0.25f;
    float cy = fast_cosf(time * 0.5f) * 0.25f;

    for (int y = 0; y < HEIGHT; y++) {
        float ny = ((y / (float)HEIGHT) * 2.0f - 1.0f) - cy;
        for (int x = 0; x < WIDTH; x++) {
            int idx = (y * WIDTH + x) * 4;
            float nx = (((x / (float)WIDTH) * 2.0f - 1.0f) * 1.333f) - cx;

            float dist = fast_sqrtf(nx * nx + ny * ny) + 0.001f;
            float angle = fast_atan2f(ny, nx);

            // UV coordinates inside the infinite cylinder
            float u = (1.5f / dist) + time * 2.5f;
            float v = (angle / 3.14159265f) * 6.0f + fast_sinf(u * 0.5f + time);

            float checker = fast_sinf(u * 3.14159f) * fast_sinf(v * 3.14159f);
            float shade = dist > 1.2f ? 1.0f : (dist / 1.2f); // Darken center depth

            uint8_t r = (uint8_t)(((checker * 0.5f + 0.5f) * 220.0f) * shade);
            uint8_t g = (uint8_t)(((fast_sinf(u + time) * 0.5f + 0.5f) * 160.0f) * shade);
            uint8_t b = (uint8_t)(((checker < 0 ? 255.0f : 90.0f)) * shade);

            pixel_buffer[idx + 0] = r;
            pixel_buffer[idx + 1] = g;
            pixel_buffer[idx + 2] = b;
            pixel_buffer[idx + 3] = ALPHA_VALUE;
        }
    }
}

// --- Effect 2: Psychedelic Mandelbrot Fractal Zoom ---
static void render_mandelbrot(int frame) {
    float t = frame * 0.015f;
    // Oscillate zoom smoothly into a rich spiral region
    float zoom_cycle = (fast_sinf(t * 0.4f) + 1.0f) * 0.5f; // 0 to 1
    float scale = 1.5f / (1.0f + zoom_cycle * zoom_cycle * 45.0f);

    float target_x = -0.743643887f;
    float target_y =  0.131825904f;
    const int max_iter = 48;

    for (int y = 0; y < HEIGHT; y++) {
        float c_im = target_y + ((y / (float)HEIGHT) - 0.5f) * 2.0f * scale;
        for (int x = 0; x < WIDTH; x++) {
            int idx = (y * WIDTH + x) * 4;
            float c_re = target_x + ((x / (float)WIDTH) - 0.5f) * 2.666f * scale;

            float z_re = 0.0f, z_im = 0.0f;
            int iter = 0;
            while (z_re * z_re + z_im * z_im <= 4.0f && iter < max_iter) {
                float next_re = z_re * z_re - z_im * z_im + c_re;
                z_im = 2.0f * z_re * z_im + c_im;
                z_re = next_re;
                iter++;
            }

            if (iter == max_iter) {
                pixel_buffer[idx + 0] = 10;
                pixel_buffer[idx + 1] = 10;
                pixel_buffer[idx + 2] = 20;
            } else {
                float phase = (iter * 0.25f) + t * 2.0f;
                pixel_buffer[idx + 0] = (uint8_t)(fast_sinf(phase) * 127.0f + 128.0f);
                pixel_buffer[idx + 1] = (uint8_t)(fast_sinf(phase + 2.094f) * 127.0f + 128.0f);
                pixel_buffer[idx + 2] = (uint8_t)(fast_sinf(phase + 4.188f) * 127.0f + 128.0f);
            }
            pixel_buffer[idx + 3] = ALPHA_VALUE;
        }
    }
}

// --- Effect 3: Classic Doom-Style Cellular Fire ---
static void render_fire(int frame) {
    // 1. Seed bottom row with random embers
    int bottom_row = (HEIGHT - 1) * WIDTH;
    for (int x = 0; x < WIDTH; x++) {
        fire_heat[bottom_row + x] = (fast_rand() & 1) ? 255 : (uint8_t)(fast_rand() % 140);
    }

    // 2. Propagate heat upward with slight wind turbulence
    for (int y = 0; y < HEIGHT - 1; y++) {
        for (int x = 0; x < WIDTH; x++) {
            int src_x = (x + (int)(fast_rand() % 3) - 1 + WIDTH) % WIDTH;
            int below = (y + 1) * WIDTH + src_x;
            int heat = fire_heat[below];
            int decay = (fast_rand() % 3);
            fire_heat[y * WIDTH + x] = (heat > decay) ? (uint8_t)(heat - decay) : 0;
        }
    }

    // 3. Map heat values (0-255) to Black -> Red -> Orange -> Yellow -> White
    for (int i = 0; i < WIDTH * HEIGHT; i++) {
        uint8_t h = fire_heat[i];
        int idx = i * 4;
        pixel_buffer[idx + 0] = h < 85 ? h * 3 : 255;
        pixel_buffer[idx + 1] = h < 85 ? 0 : (h < 170 ? (h - 85) * 3 : 255);
        pixel_buffer[idx + 2] = h < 170 ? 0 : (h - 170) * 3;
        pixel_buffer[idx + 3] = ALPHA_VALUE;
    }
}

// --- Exports ---
WASM_EXPORT uint8_t* get_buffer_ptr(void) {
    return pixel_buffer;
}

WASM_EXPORT void compute_effect(int effect_id, int frame_count) {
    switch (effect_id) {
        case 0: render_plasma(frame_count); break;
        case 1: render_tunnel(frame_count); break;
        case 2: render_mandelbrot(frame_count); break;
        case 3: render_fire(frame_count); break;
        default: render_plasma(frame_count); break;
    }
}


// clang --target=wasm32 -O3 -nostdlib "-Wl,--no-entry" "-Wl,--export-dynamic" -o effects.wasm effects.c

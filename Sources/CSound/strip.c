#include "CSound.h"
#include <math.h>
#include <os/lock.h>
#include <stdatomic.h>
#include <stdlib.h>
#include <string.h>

typedef struct { float gain; int count; ts_biquad band[TS_BANDS]; } params;

struct ts_strip {
    os_unfair_lock lock;      // guards `next`; the audio thread only tries it
    params next;
    params goal;              // audio thread's own copy
    params now;               // what is heard, easing towards the goal
    float z[2][TS_BANDS][2];
    float limit;
    bool fresh;
    _Atomic float peak;
    _Atomic unsigned calls;
};

static const ts_biquad flat = {1, 0, 0, 0, 0};

static void reset(params *p) { p->gain = 1; p->count = 0; for (int i = 0; i < TS_BANDS; i++) p->band[i] = flat; }

ts_strip *ts_make(void) {
    ts_strip *s = calloc(1, sizeof(ts_strip));
    s->lock = OS_UNFAIR_LOCK_INIT;
    reset(&s->next); reset(&s->goal); reset(&s->now);
    s->limit = 1; s->fresh = true;
    return s;
}
void ts_free(ts_strip *s) { free(s); }

void ts_set(ts_strip *s, float gain, const ts_biquad *bands, int count) {
    params p; reset(&p);
    p.gain = gain;
    if (bands) { p.count = count < 0 ? 0 : count > TS_BANDS ? TS_BANDS : count; memcpy(p.band, bands, sizeof(ts_biquad) * (size_t)p.count); }
    os_unfair_lock_lock(&s->lock); s->next = p; os_unfair_lock_unlock(&s->lock);
}
float ts_peak(ts_strip *s) { return atomic_exchange_explicit(&s->peak, 0, memory_order_relaxed); }
unsigned ts_calls(ts_strip *s) { return atomic_load_explicit(&s->calls, memory_order_relaxed); }

static inline float ease(float a, float b) { float d = b - a; return fabsf(d) < 1e-6f ? b : a + d * 0.12f; }

void ts_process(ts_strip *s, float *l, float *r, int stride, int frames) {
    if (os_unfair_lock_trylock(&s->lock)) { s->goal = s->next; os_unfair_lock_unlock(&s->lock); }
    if (s->fresh) { s->now = s->goal; s->fresh = false; }
    float peak = 0;
    for (int at = 0; at < frames; at += 32) {
        int n = frames - at < 32 ? frames - at : 32;
        // Ease every 32 frames so moving a slider never clicks. Any mix of two stable filters is stable.
        float from = s->now.gain, to = ease(from, s->goal.gain), step = (to - from) / (float)n;
        s->now.gain = to;
        int bands = s->goal.count > s->now.count ? s->goal.count : s->now.count;
        bool settled = true;
        for (int i = 0; i < bands; i++) {
            ts_biquad *a = &s->now.band[i]; const ts_biquad *b = &s->goal.band[i];
            a->b0 = ease(a->b0, b->b0); a->b1 = ease(a->b1, b->b1); a->b2 = ease(a->b2, b->b2); a->a1 = ease(a->a1, b->a1); a->a2 = ease(a->a2, b->a2);
            if (memcmp(a, b, sizeof *a)) settled = false;
        }
        s->now.count = settled ? s->goal.count : bands;
        for (int k = 0; k < n; k++) {
            float x[2] = { l[(at + k) * stride], r[(at + k) * stride] };
            for (int c = 0; c < 2; c++) {
                float v = isfinite(x[c]) ? x[c] : 0;
                for (int i = 0; i < bands; i++) {
                    const ts_biquad *q = &s->now.band[i]; float *z = s->z[c][i];
                    float y = q->b0 * v + z[0];
                    z[0] = q->b1 * v - q->a1 * y + z[1];
                    z[1] = q->b2 * v - q->a2 * y;
                    v = y;
                }
                x[c] = v * (from + step * (float)(k + 1));
            }
            // Boosted sound gets turned down for a moment instead of crackling.
            float top = fmaxf(fabsf(x[0]), fabsf(x[1]));
            float want = top > 0.98f ? 0.98f / top : 1;
            s->limit = want < s->limit ? want : s->limit + (1 - s->limit) * 0.0002f;
            if (s->limit > want) s->limit = want;
            x[0] *= s->limit; x[1] *= s->limit;
            top *= s->limit;
            if (top > peak) peak = top;
            l[(at + k) * stride] = x[0]; r[(at + k) * stride] = x[1];
        }
    }
    for (int c = 0; c < 2; c++) for (int i = 0; i < TS_BANDS; i++) for (int k = 0; k < 2; k++) if (fabsf(s->z[c][i][k]) < 1e-20f) s->z[c][i][k] = 0;
    float old = atomic_load_explicit(&s->peak, memory_order_relaxed);
    if (peak > old) atomic_store_explicit(&s->peak, peak, memory_order_relaxed);
}

typedef struct { float *l, *r; int stride, frames; } view;

/// The stereo pair of a buffer list: its last buffers (a tap comes after the device's own inputs) or its first.
static view pair(const AudioBufferList *b, bool last) {
    view v = {0};
    if (!b || b->mNumberBuffers == 0) return v;
    UInt32 i = last ? b->mNumberBuffers - 1 : 0;
    const AudioBuffer *a = &b->mBuffers[i];
    if (!a->mData || a->mNumberChannels == 0) return v;
    v.stride = (int)a->mNumberChannels; v.frames = (int)(a->mDataByteSize / sizeof(float) / a->mNumberChannels);
    v.l = a->mData; v.r = v.l + (a->mNumberChannels > 1 ? 1 : 0);
    if (a->mNumberChannels == 1 && b->mNumberBuffers > 1) {
        const AudioBuffer *o = &b->mBuffers[last ? i - 1 : i + 1];
        if (o->mData && o->mNumberChannels == 1 && o->mDataByteSize == a->mDataByteSize) { if (last) v.l = o->mData; else v.r = o->mData; }
    }
    return v;
}

OSStatus ts_io(AudioObjectID device, const AudioTimeStamp *now, const AudioBufferList *input, const AudioTimeStamp *inputTime, AudioBufferList *output, const AudioTimeStamp *outputTime, void *client) {
    (void)device; (void)now; (void)inputTime; (void)outputTime;
    ts_strip *s = client;
    for (UInt32 i = 0; output && i < output->mNumberBuffers; i++) if (output->mBuffers[i].mData) memset(output->mBuffers[i].mData, 0, output->mBuffers[i].mDataByteSize);
    if (!s) return noErr;
    atomic_fetch_add_explicit(&s->calls, 1, memory_order_relaxed);
    view in = pair(input, true), out = pair(output, false);
    int frames = in.frames < out.frames ? in.frames : out.frames;
    if (!in.l || !out.l || frames <= 0) return noErr;
    float a[512], b[512];
    for (int at = 0; at < frames; at += 512) {
        int n = frames - at < 512 ? frames - at : 512;
        for (int k = 0; k < n; k++) { a[k] = in.l[(at + k) * in.stride]; b[k] = in.r[(at + k) * in.stride]; }
        ts_process(s, a, b, 1, n);
        if (out.l == out.r) for (int k = 0; k < n; k++) out.l[(at + k) * out.stride] = (a[k] + b[k]) * 0.5f;
        else for (int k = 0; k < n; k++) { out.l[(at + k) * out.stride] = a[k]; out.r[(at + k) * out.stride] = b[k]; }
    }
    return noErr;
}

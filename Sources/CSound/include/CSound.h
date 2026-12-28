#ifndef CSOUND_H
#define CSOUND_H
#include <CoreAudio/CoreAudio.h>
#include <stdbool.h>

// One strip of the mixer: equaliser, volume and a limiter, for stereo float audio.
// ts_set and ts_peak may be called from any thread while ts_io runs in the audio thread.

#define TS_BANDS 10

typedef struct { float b0, b1, b2, a1, a2; } ts_biquad;
typedef struct ts_strip ts_strip;

ts_strip *_Nonnull ts_make(void);
void ts_free(ts_strip *_Nonnull s);
/// gain is linear and covers volume, mute and the equaliser's headroom.
void ts_set(ts_strip *_Nonnull s, float gain, const ts_biquad *_Nullable bands, int count);
/// The loudest sample since the last call, after everything.
float ts_peak(ts_strip *_Nonnull s);
/// How many times the audio thread has called.
unsigned ts_calls(ts_strip *_Nonnull s);
void ts_process(ts_strip *_Nonnull s, float *_Nonnull left, float *_Nonnull right, int stride, int frames);
/// The AudioDeviceIOProc; `client` is the strip.
OSStatus ts_io(AudioObjectID device, const AudioTimeStamp *_Nonnull now, const AudioBufferList *_Nonnull input, const AudioTimeStamp *_Nonnull inputTime,
               AudioBufferList *_Nonnull output, const AudioTimeStamp *_Nonnull outputTime, void *_Nullable client);
#endif

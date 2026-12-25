#ifndef CMULTITOUCH_H
#define CMULTITOUCH_H

#include <stdbool.h>
#include <stdint.h>

#define HP_MAX_TOUCHES 16

/// Simplified touch handed to Swift. x/y are normalized 0..1 (y = 0 is the edge nearest the user).
typedef struct {
    int32_t identifier;
    int32_t state;   // 1 start, 2 hover, 3 making, 4 touching, 5 breaking, 6 lingering, 7 leaving
    float x;
    float y;
    float size;      // total capacitance
    float pressure;  // force reading (TrackWeight found it reads roughly in grams)
    float majorAxis;
    float minorAxis;
} HPTouch;

typedef void (*HPFrameHandler)(const HPTouch *touches, int32_t count, double timestamp, int32_t deviceIndex, bool builtIn);

/// Loads MultitouchSupport and starts every multitouch device. Returns device count, or -1 if the framework is unavailable.
int32_t hp_mt_start(HPFrameHandler handler);
void hp_mt_stop(void);
/// Surface size of the built-in trackpad (or first device), in hundredths of a millimetre.
bool hp_mt_surface_size(int32_t *width, int32_t *height);
/// Fire the trackpad's Taptic Engine. Returns 0 on success.
int32_t hp_haptic(int32_t actuationID);

#endif

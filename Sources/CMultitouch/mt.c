#include "CMultitouch.h"
#include <dlfcn.h>
#include <CoreFoundation/CoreFoundation.h>

// Layout of the private MTTouch struct (96 bytes on 64-bit).
typedef struct { float x, y; } MTPoint;
typedef struct { MTPoint position, velocity; } MTVector;
typedef struct {
    int frame;
    double timestamp;
    int identifier;
    int state;
    int fingerId;
    int handId;
    MTVector normalized;
    float zTotal;
    float pressure;
    float angle;
    float majorAxis;
    float minorAxis;
    MTVector absolute;
    int field14;
    int field15;
    float zDensity;
} MTTouch;

_Static_assert(sizeof(MTTouch) == 96, "MTTouch layout mismatch");

typedef void *MTDeviceRef;
typedef int (*MTFrameCallbackFn)(MTDeviceRef, MTTouch *, int, double, int);

static CFMutableArrayRef (*p_CreateList)(void);
static void (*p_Register)(MTDeviceRef, MTFrameCallbackFn);
static void (*p_Unregister)(MTDeviceRef, MTFrameCallbackFn);
static int (*p_Start)(MTDeviceRef, int);
static int (*p_Stop)(MTDeviceRef);
static bool (*p_IsBuiltIn)(MTDeviceRef);
static int (*p_GetDims)(MTDeviceRef, int *, int *);
static int (*p_GetDeviceID)(MTDeviceRef, uint64_t *);
static CFTypeRef (*p_ActCreate)(uint64_t);
static int (*p_ActOpen)(CFTypeRef);
static int (*p_ActActuate)(CFTypeRef, int32_t, uint32_t, float, float);

static void *gLib;
static HPFrameHandler gHandler;
static CFMutableArrayRef gDevices;
static CFTypeRef gActuator;

static bool hp_load(void) {
    if (gLib) return p_CreateList && p_Register && p_Start;
    gLib = dlopen("/System/Library/PrivateFrameworks/MultitouchSupport.framework/MultitouchSupport", RTLD_NOW);
    if (!gLib) return false;
    p_CreateList = dlsym(gLib, "MTDeviceCreateList");
    p_Register = dlsym(gLib, "MTRegisterContactFrameCallback");
    p_Unregister = dlsym(gLib, "MTUnregisterContactFrameCallback");
    p_Start = dlsym(gLib, "MTDeviceStart");
    p_Stop = dlsym(gLib, "MTDeviceStop");
    p_IsBuiltIn = dlsym(gLib, "MTDeviceIsBuiltIn");
    p_GetDims = dlsym(gLib, "MTDeviceGetSensorSurfaceDimensions");
    p_GetDeviceID = dlsym(gLib, "MTDeviceGetDeviceID");
    p_ActCreate = dlsym(gLib, "MTActuatorCreateFromDeviceID");
    p_ActOpen = dlsym(gLib, "MTActuatorOpen");
    p_ActActuate = dlsym(gLib, "MTActuatorActuate");
    return p_CreateList && p_Register && p_Start;
}

static int32_t hp_index_of(MTDeviceRef dev) {
    CFMutableArrayRef devices = gDevices;
    if (!devices) return 0;
    CFIndex n = CFArrayGetCount(devices);
    for (CFIndex i = 0; i < n; i++) {
        if (CFArrayGetValueAtIndex(devices, i) == dev) return (int32_t)i;
    }
    return 0;
}

static int hp_frame(MTDeviceRef dev, MTTouch *touches, int n, double ts, int frame) {
    (void)frame;
    HPFrameHandler h = gHandler;
    if (!h) return 0;
    HPTouch buf[HP_MAX_TOUCHES];
    if (n < 0) n = 0;
    if (n > HP_MAX_TOUCHES) n = HP_MAX_TOUCHES;
    for (int i = 0; i < n; i++) {
        buf[i].identifier = touches[i].identifier;
        buf[i].state = touches[i].state;
        buf[i].x = touches[i].normalized.position.x;
        buf[i].y = touches[i].normalized.position.y;
        buf[i].size = touches[i].zTotal;
        buf[i].pressure = touches[i].pressure;
        buf[i].majorAxis = touches[i].majorAxis;
        buf[i].minorAxis = touches[i].minorAxis;
    }
    bool builtIn = p_IsBuiltIn ? p_IsBuiltIn(dev) : true;
    h(buf, n, ts, hp_index_of(dev), builtIn);
    return 0;
}

int32_t hp_mt_start(HPFrameHandler handler) {
    if (!hp_load()) return -1;
    hp_mt_stop();
    gHandler = handler;
    gDevices = p_CreateList();
    if (!gDevices) return 0;
    CFIndex n = CFArrayGetCount(gDevices);
    for (CFIndex i = 0; i < n; i++) {
        MTDeviceRef dev = (MTDeviceRef)CFArrayGetValueAtIndex(gDevices, i);
        p_Register(dev, hp_frame);
        p_Start(dev, 0);
    }
    return (int32_t)n;
}

void hp_mt_stop(void) {
    if (!gDevices) return;
    CFIndex n = CFArrayGetCount(gDevices);
    for (CFIndex i = 0; i < n; i++) {
        MTDeviceRef dev = (MTDeviceRef)CFArrayGetValueAtIndex(gDevices, i);
        if (p_Unregister) p_Unregister(dev, hp_frame);
        if (p_Stop) p_Stop(dev);
    }
    // Intentionally not released: releasing stopped MT devices is known to crash on some macOS builds.
    gDevices = NULL;
}

static MTDeviceRef hp_primary_device(void) {
    if (!gDevices) return NULL;
    CFIndex n = CFArrayGetCount(gDevices);
    for (CFIndex i = 0; i < n; i++) {
        MTDeviceRef dev = (MTDeviceRef)CFArrayGetValueAtIndex(gDevices, i);
        if (!p_IsBuiltIn || p_IsBuiltIn(dev)) return dev;
    }
    return n > 0 ? (MTDeviceRef)CFArrayGetValueAtIndex(gDevices, 0) : NULL;
}

bool hp_mt_surface_size(int32_t *width, int32_t *height) {
    MTDeviceRef dev = hp_primary_device();
    if (!dev || !p_GetDims) return false;
    int w = 0, h = 0;
    p_GetDims(dev, &w, &h);
    if (w <= 0 || h <= 0) return false;
    *width = w;
    *height = h;
    return true;
}

int32_t hp_haptic(int32_t actuationID) {
    if (!hp_load() || !p_ActCreate || !p_ActOpen || !p_ActActuate || !p_GetDeviceID) return -1;
    if (!gActuator) {
        MTDeviceRef dev = hp_primary_device();
        if (!dev) return -2;
        uint64_t devID = 0;
        if (p_GetDeviceID(dev, &devID) != 0 || devID == 0) return -3;
        CFTypeRef act = p_ActCreate(devID);
        if (!act) return -4;
        if (p_ActOpen(act) != 0) { CFRelease(act); return -5; }
        gActuator = act;
    }
    return p_ActActuate(gActuator, actuationID, 0, 0.0f, 0.0f);
}

// TactileMic: a sound driver with one device, "Tactile Microphone". What is played into it comes out of it as a microphone.
// It holds a second of sound in memory and does nothing else: no files, no network.
#include <CoreAudio/AudioServerPlugIn.h>
#include <CoreFoundation/CoreFoundation.h>
#include <mach/mach_time.h>
#include <pthread.h>
#include <stdatomic.h>
#include <string.h>

enum { kPlug = kAudioObjectPlugInObject, kDevice = 2, kIn = 3, kOut = 4 };
#define RATE 48000.0
#define CH 2
#define RING 48000u
#define PERIOD 16384u

static AudioServerPlugInHostRef host;
static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
static _Atomic UInt32 refs = 1;
static UInt32 running;
static UInt64 anchor;
static double ticks;
static float ring[RING * CH];
static _Atomic UInt64 written;       // the frame after the last one played in
static _Atomic UInt32 inOn = 1, outOn = 1;

static HRESULT query(void *, REFIID, LPVOID *);
static ULONG retain(void *d) { (void)d; return ++refs; }
static ULONG release(void *d) { (void)d; return refs > 1 ? --refs : 1; }
static OSStatus init(AudioServerPlugInDriverRef d, AudioServerPlugInHostRef h) {
    (void)d; host = h; mach_timebase_info_data_t t; mach_timebase_info(&t);
    ticks = 1e9 * t.denom / t.numer / RATE; return 0;
}
static OSStatus create(AudioServerPlugInDriverRef d, CFDictionaryRef x, const AudioServerPlugInClientInfo *c, AudioObjectID *o) { (void)d; (void)x; (void)c; (void)o; return kAudioHardwareUnsupportedOperationError; }
static OSStatus destroy(AudioServerPlugInDriverRef d, AudioObjectID o) { (void)d; (void)o; return kAudioHardwareUnsupportedOperationError; }
static OSStatus client(AudioServerPlugInDriverRef d, AudioObjectID o, const AudioServerPlugInClientInfo *c) { (void)d; (void)c; return o == kDevice ? 0 : kAudioHardwareBadObjectError; }
static OSStatus config(AudioServerPlugInDriverRef d, AudioObjectID o, UInt64 a, void *i) { (void)d; (void)a; (void)i; return o == kDevice ? 0 : kAudioHardwareBadObjectError; }

static AudioStreamBasicDescription format(void) {
    AudioStreamBasicDescription f = { RATE, kAudioFormatLinearPCM, kAudioFormatFlagIsFloat | kAudioFormatFlagsNativeEndian | kAudioFormatFlagIsPacked, 4 * CH, 1, 4 * CH, CH, 32, 0 };
    return f;
}
static UInt32 scopeStreams(AudioObjectPropertyScope s, AudioObjectID *l) {
    UInt32 n = 0;
    if (s != kAudioObjectPropertyScopeOutput) l[n++] = kIn;
    if (s != kAudioObjectPropertyScopeInput) l[n++] = kOut;
    return n;
}

// Every property in one place. `out` NULL asks only for the size.
static OSStatus property(AudioObjectID o, const AudioObjectPropertyAddress *a, UInt32 room, UInt32 *size, void *out) {
#define GIVE(T, V) do { *size = sizeof(T); if (out) { if (room < sizeof(T)) return kAudioHardwareBadPropertySizeError; *(T *)out = (V); } return 0; } while (0)
#define LIST(T, N, ...) do { T l_[] = { __VA_ARGS__ }; UInt32 n_ = (N); if (out) { UInt32 m_ = room / sizeof(T); if (n_ > m_) n_ = m_; memcpy(out, l_, n_ * sizeof(T)); } *size = n_ * sizeof(T); return 0; } while (0)
#define NOTHING do { *size = 0; return 0; } while (0)
    if (o == kPlug) switch (a->mSelector) {
        case kAudioObjectPropertyBaseClass: GIVE(AudioClassID, kAudioObjectClassID);
        case kAudioObjectPropertyClass: GIVE(AudioClassID, kAudioPlugInClassID);
        case kAudioObjectPropertyOwner: GIVE(AudioObjectID, kAudioObjectUnknown);
        case kAudioObjectPropertyManufacturer: GIVE(CFStringRef, CFSTR("Tactile"));
        case kAudioObjectPropertyOwnedObjects: case kAudioPlugInPropertyDeviceList: LIST(AudioObjectID, 1, kDevice);
        case kAudioPlugInPropertyBoxList: case kAudioPlugInPropertyClockDeviceList: NOTHING;
        case kAudioPlugInPropertyTranslateUIDToDevice: GIVE(AudioObjectID, kDevice);
        case kAudioPlugInPropertyResourceBundle: GIVE(CFStringRef, CFSTR(""));
        default: return kAudioHardwareUnknownPropertyError;
    }
    if (o == kDevice) switch (a->mSelector) {
        case kAudioObjectPropertyBaseClass: GIVE(AudioClassID, kAudioObjectClassID);
        case kAudioObjectPropertyClass: GIVE(AudioClassID, kAudioDeviceClassID);
        case kAudioObjectPropertyOwner: GIVE(AudioObjectID, kPlug);
        case kAudioObjectPropertyName: GIVE(CFStringRef, CFSTR("Tactile Microphone"));
        case kAudioObjectPropertyManufacturer: GIVE(CFStringRef, CFSTR("Tactile"));
        case kAudioDevicePropertyDeviceUID: GIVE(CFStringRef, CFSTR("TactileMicrophone"));
        case kAudioDevicePropertyModelUID: GIVE(CFStringRef, CFSTR("TactileMicrophoneModel"));
        case kAudioDevicePropertyTransportType: GIVE(UInt32, kAudioDeviceTransportTypeVirtual);
        case kAudioDevicePropertyRelatedDevices: LIST(AudioObjectID, 1, kDevice);
        case kAudioDevicePropertyClockDomain: GIVE(UInt32, 0);
        case kAudioDevicePropertyDeviceIsAlive: GIVE(UInt32, 1);
        case kAudioDevicePropertyDeviceIsRunning: GIVE(UInt32, running > 0);
        // a microphone anyone may choose; as speakers it would only be confusing
        case kAudioDevicePropertyDeviceCanBeDefaultDevice: GIVE(UInt32, a->mScope == kAudioObjectPropertyScopeInput);
        case kAudioDevicePropertyDeviceCanBeDefaultSystemDevice: GIVE(UInt32, 0);
        case kAudioDevicePropertyLatency: case kAudioDevicePropertySafetyOffset: GIVE(UInt32, 0);
        case kAudioDevicePropertyStreams: case kAudioObjectPropertyOwnedObjects: { AudioObjectID s[2] = {0, 0}; UInt32 n = scopeStreams(a->mScope, s); LIST(AudioObjectID, n, s[0], s[1]); }
        case kAudioObjectPropertyControlList: NOTHING;
        case kAudioDevicePropertyNominalSampleRate: GIVE(Float64, RATE);
        case kAudioDevicePropertyAvailableNominalSampleRates: { AudioValueRange r = { RATE, RATE }; GIVE(AudioValueRange, r); }
        case kAudioDevicePropertyIsHidden: GIVE(UInt32, 0);
        case kAudioDevicePropertyPreferredChannelsForStereo: LIST(UInt32, 2, 1, 2);
        case kAudioDevicePropertyZeroTimeStampPeriod: GIVE(UInt32, PERIOD);
        default: return kAudioHardwareUnknownPropertyError;
    }
    if (o == kIn || o == kOut) switch (a->mSelector) {
        case kAudioObjectPropertyBaseClass: GIVE(AudioClassID, kAudioObjectClassID);
        case kAudioObjectPropertyClass: GIVE(AudioClassID, kAudioStreamClassID);
        case kAudioObjectPropertyOwner: GIVE(AudioObjectID, kDevice);
        case kAudioObjectPropertyOwnedObjects: NOTHING;
        case kAudioStreamPropertyIsActive: GIVE(UInt32, o == kIn ? inOn : outOn);
        case kAudioStreamPropertyDirection: GIVE(UInt32, o == kIn);
        case kAudioStreamPropertyTerminalType: GIVE(UInt32, o == kIn ? kAudioStreamTerminalTypeMicrophone : kAudioStreamTerminalTypeSpeaker);
        case kAudioStreamPropertyStartingChannel: GIVE(UInt32, 1);
        case kAudioStreamPropertyLatency: GIVE(UInt32, 0);
        case kAudioStreamPropertyVirtualFormat: case kAudioStreamPropertyPhysicalFormat: GIVE(AudioStreamBasicDescription, format());
        case kAudioStreamPropertyAvailableVirtualFormats: case kAudioStreamPropertyAvailablePhysicalFormats: { AudioStreamRangedDescription r = { format(), { RATE, RATE } }; GIVE(AudioStreamRangedDescription, r); }
        default: return kAudioHardwareUnknownPropertyError;
    }
    return kAudioHardwareBadObjectError;
}
static Boolean has(AudioServerPlugInDriverRef d, AudioObjectID o, pid_t p, const AudioObjectPropertyAddress *a) { (void)d; (void)p; UInt32 z; return property(o, a, 0, &z, NULL) == 0; }
static OSStatus settable(AudioServerPlugInDriverRef d, AudioObjectID o, pid_t p, const AudioObjectPropertyAddress *a, Boolean *s) {
    (void)d; (void)p; UInt32 z; OSStatus e = property(o, a, 0, &z, NULL); if (e) return e;
    *s = a->mSelector == kAudioStreamPropertyIsActive || a->mSelector == kAudioDevicePropertyNominalSampleRate || a->mSelector == kAudioStreamPropertyVirtualFormat || a->mSelector == kAudioStreamPropertyPhysicalFormat; return 0;
}
static OSStatus dataSize(AudioServerPlugInDriverRef d, AudioObjectID o, pid_t p, const AudioObjectPropertyAddress *a, UInt32 qn, const void *q, UInt32 *z) { (void)d; (void)p; (void)qn; (void)q; return property(o, a, 0, z, NULL); }
static OSStatus getData(AudioServerPlugInDriverRef d, AudioObjectID o, pid_t p, const AudioObjectPropertyAddress *a, UInt32 qn, const void *q, UInt32 room, UInt32 *z, void *out) {
    (void)d; (void)p;
    if (o == kPlug && a->mSelector == kAudioPlugInPropertyTranslateUIDToDevice) {
        if (qn != sizeof(CFStringRef) || !q) return kAudioHardwareBadPropertySizeError;
        if (room < sizeof(AudioObjectID)) return kAudioHardwareBadPropertySizeError;
        *(AudioObjectID *)out = CFStringCompare(*(const CFStringRef *)q, CFSTR("TactileMicrophone"), 0) == kCFCompareEqualTo ? kDevice : kAudioObjectUnknown;
        *z = sizeof(AudioObjectID); return 0;
    }
    return property(o, a, room, z, out);
}
static OSStatus setData(AudioServerPlugInDriverRef d, AudioObjectID o, pid_t p, const AudioObjectPropertyAddress *a, UInt32 qn, const void *q, UInt32 n, const void *v) {
    (void)d; (void)p; (void)qn; (void)q;
    if ((o == kIn || o == kOut) && a->mSelector == kAudioStreamPropertyIsActive) { if (n != 4) return kAudioHardwareBadPropertySizeError; if (o == kIn) inOn = *(const UInt32 *)v != 0; else outOn = *(const UInt32 *)v != 0; return 0; }
    if (o == kDevice && a->mSelector == kAudioDevicePropertyNominalSampleRate) { if (n != 8) return kAudioHardwareBadPropertySizeError; return *(const Float64 *)v == RATE ? 0 : kAudioHardwareIllegalOperationError; }
    if ((o == kIn || o == kOut) && (a->mSelector == kAudioStreamPropertyVirtualFormat || a->mSelector == kAudioStreamPropertyPhysicalFormat)) {
        if (n != sizeof(AudioStreamBasicDescription)) return kAudioHardwareBadPropertySizeError;
        const AudioStreamBasicDescription *f = v; return f->mSampleRate == RATE && f->mFormatID == kAudioFormatLinearPCM && f->mChannelsPerFrame == CH ? 0 : kAudioDeviceUnsupportedFormatError;
    }
    return kAudioHardwareUnknownPropertyError;
}

static OSStatus startIO(AudioServerPlugInDriverRef d, AudioObjectID o, UInt32 c) {
    (void)d; (void)c; if (o != kDevice) return kAudioHardwareBadObjectError;
    pthread_mutex_lock(&lock); if (running++ == 0) { anchor = mach_absolute_time(); written = 0; memset(ring, 0, sizeof ring); } pthread_mutex_unlock(&lock); return 0;
}
static OSStatus stopIO(AudioServerPlugInDriverRef d, AudioObjectID o, UInt32 c) { (void)d; (void)c; if (o != kDevice) return kAudioHardwareBadObjectError; pthread_mutex_lock(&lock); if (running) running--; pthread_mutex_unlock(&lock); return 0; }
static OSStatus zero(AudioServerPlugInDriverRef d, AudioObjectID o, UInt32 c, Float64 *s, UInt64 *h, UInt64 *seed) {
    (void)d; (void)c; if (o != kDevice) return kAudioHardwareBadObjectError;
    UInt64 n = (UInt64)((double)(mach_absolute_time() - anchor) / (ticks * PERIOD));
    *s = (Float64)(n * PERIOD); *h = anchor + (UInt64)(n * PERIOD * ticks); *seed = 1; return 0;
}
static OSStatus will(AudioServerPlugInDriverRef d, AudioObjectID o, UInt32 c, UInt32 op, Boolean *w, Boolean *in) { (void)d; (void)c; if (o != kDevice) return kAudioHardwareBadObjectError; *w = op == kAudioServerPlugInIOOperationReadInput || op == kAudioServerPlugInIOOperationWriteMix; *in = true; return 0; }
static OSStatus around(AudioServerPlugInDriverRef d, AudioObjectID o, UInt32 c, UInt32 op, UInt32 n, const AudioServerPlugInIOCycleInfo *i) { (void)d; (void)o; (void)c; (void)op; (void)n; (void)i; return 0; }
static OSStatus doIO(AudioServerPlugInDriverRef d, AudioObjectID o, AudioObjectID s, UInt32 c, UInt32 op, UInt32 n, const AudioServerPlugInIOCycleInfo *i, void *main, void *second) {
    (void)d; (void)s; (void)c; (void)second; if (o != kDevice) return kAudioHardwareBadObjectError;
    float *b = main;
    if (op == kAudioServerPlugInIOOperationWriteMix) {
        UInt64 at = (UInt64)i->mOutputTime.mSampleTime;
        for (UInt32 k = 0; k < n; k++) memcpy(&ring[((at + k) % RING) * CH], &b[k * CH], sizeof(float) * CH);
        written = at + n;
    } else if (op == kAudioServerPlugInIOOperationReadInput) {
        UInt64 at = (UInt64)i->mInputTime.mSampleTime, end = written;
        for (UInt32 k = 0; k < n; k++) { // only what was really played, and not twice
            UInt64 f = at + k;
            if (f < end && end - f < RING) memcpy(&b[k * CH], &ring[(f % RING) * CH], sizeof(float) * CH); else memset(&b[k * CH], 0, sizeof(float) * CH);
        }
    }
    return 0;
}

static AudioServerPlugInDriverInterface table = { NULL, query, retain, release, init, create, destroy, client, client, config, config, has, settable, dataSize, getData, setData, startIO, stopIO, zero, will, around, doIO, around };
static AudioServerPlugInDriverInterface *driver = &table;

static HRESULT query(void *d, REFIID id, LPVOID *out) {
    CFUUIDRef u = CFUUIDCreateFromUUIDBytes(NULL, id); HRESULT r = E_NOINTERFACE;
    if (CFEqual(u, IUnknownUUID) || CFEqual(u, kAudioServerPlugInDriverInterfaceUUID)) { retain(d); *out = &driver; r = S_OK; }
    CFRelease(u); return r;
}
__attribute__((visibility("default"))) void *TactileMic_Create(CFAllocatorRef a, CFUUIDRef type) { (void)a; return CFEqual(type, kAudioServerPlugInTypeUUID) ? &driver : NULL; }

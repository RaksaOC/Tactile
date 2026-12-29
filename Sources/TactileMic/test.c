// Calls the driver the way coreaudiod does, without installing it.
#include "mic.c"
#include <stdio.h>
static int bad;
#define OK(what, v) do { int v_ = (v); printf("%s %s\n", v_ ? "ok  " : "FAIL", what); bad += !v_; } while (0)
int main(void) {
    AudioServerPlugInDriverRef r = TactileMic_Create(NULL, kAudioServerPlugInTypeUUID); OK("factory", r != NULL); OK("wrong type refused", TactileMic_Create(NULL, IUnknownUUID) == NULL);
    void *x = NULL; OK("interface", (*r)->QueryInterface(r, CFUUIDGetUUIDBytes(kAudioServerPlugInDriverInterfaceUUID), &x) == S_OK && x == r); OK("other interface refused", (*r)->QueryInterface(r, CFUUIDGetUUIDBytes(CFUUIDCreate(NULL)), &x) != S_OK);
    OK("starts", (*r)->Initialize(r, NULL) == 0);
    AudioObjectID ids[] = { kPlug, kDevice, kIn, kOut }; UInt32 props[] = { 'bcls', 'clas', 'stdv', 'lnam', 'lmak', 'ownd', 'dev#', 'uidd', 'uid ', 'muid', 'tran', 'akin', 'clkd', 'livn', 'goin', 'dflt', 'sflt', 'ltnc', 'stm#', 'ctrl', 'saft', 'nsrt', 'nsr#', 'hidn', 'dch2', 'ring', 'sact', 'sdir', 'term', 'schn', 'sfmt', 'pft ', 'sfma', 'pfta', 'xxxx' };
    int agree = 1, any = 0;
    for (int o = 0; o < 4; o++) for (unsigned p = 0; p < sizeof props / 4; p++) for (int s = 0; s < 3; s++) {
        AudioObjectPropertyScope sc[] = { 'glob', 'inpt', 'outp' }; AudioObjectPropertyAddress a = { props[p], sc[s], 0 }; UInt32 z = 0, got = 0; char buf[512];
        if (!(*r)->HasProperty(r, ids[o], 1, &a)) continue; any++;
        if ((*r)->GetPropertyDataSize(r, ids[o], 1, &a, 0, NULL, &z) || z > sizeof buf) agree = 0;
        if (props[p] == 'uidd') continue;
        if ((*r)->GetPropertyData(r, ids[o], 1, &a, 0, NULL, z, &got, buf) || got != z) { agree = 0; printf("  differs %d %.4s\n", ids[o], (char *)&props[p]); }
    }
    printf("properties: %d\n", any); OK("sizes and values agree", agree && any > 60);
    AudioObjectPropertyAddress st = { 'stm#', 'inpt', 0 }; AudioObjectID l[2]; UInt32 z; (*r)->GetPropertyData(r, kDevice, 1, &st, 0, NULL, 8, &z, l); OK("one input stream", z == 4 && l[0] == kIn);
    CFStringRef u = CFSTR("TactileMicrophone"), w = CFSTR("nobody"); AudioObjectPropertyAddress t = { 'uidd', 'glob', 0 }; AudioObjectID d;
    (*r)->GetPropertyData(r, kPlug, 1, &t, 8, &u, 4, &z, &d); OK("found by name", d == kDevice); (*r)->GetPropertyData(r, kPlug, 1, &t, 8, &w, 4, &z, &d); OK("others are not", d == 0);
    (*r)->StartIO(r, kDevice, 1); Float64 a1, a2; UInt64 h1, h2, seed; (*r)->GetZeroTimeStamp(r, kDevice, 1, &a1, &h1, &seed); struct timespec q = { 0, 700000000 }; nanosleep(&q, NULL); (*r)->GetZeroTimeStamp(r, kDevice, 1, &a2, &h2, &seed);
    OK("the clock runs at 48 kHz", a2 > a1 && ((UInt64)a2 % PERIOD) == 0 && ((h2 - h1) / ticks - (a2 - a1)) < 1 && ((h2 - h1) / ticks - (a2 - a1)) > -1);
    float in[512 * 2], out[512 * 2]; int same = 1, quiet = 1; AudioServerPlugInIOCycleInfo c; memset(&c, 0, sizeof c);
    for (int k = 0; k < 400; k++) { for (int i = 0; i < 1024; i++) in[i] = (float)(k * 1024 + i); c.mOutputTime.mSampleTime = k * 512; (*r)->DoIOOperation(r, kDevice, kOut, 1, kAudioServerPlugInIOOperationWriteMix, 512, &c, in, NULL);
        c.mInputTime.mSampleTime = k * 512; (*r)->DoIOOperation(r, kDevice, kIn, 1, kAudioServerPlugInIOOperationReadInput, 512, &c, out, NULL); same &= !memcmp(in, out, sizeof in); }
    c.mInputTime.mSampleTime = 400 * 512 + 100; (*r)->DoIOOperation(r, kDevice, kIn, 1, kAudioServerPlugInIOOperationReadInput, 512, &c, out, NULL); for (int i = 0; i < 1024; i++) quiet &= out[i] == 0;
    OK("sound comes out as it went in", same); OK("silence when nothing is played", quiet); (*r)->StopIO(r, kDevice, 1); OK("stops", running == 0);
    printf(bad ? "%d failed\n" : "all good\n", bad); return bad;
}

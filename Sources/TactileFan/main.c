// tactile-fan: the only part of Tactile that runs as root, and all it can do is set fan speeds.
//
//   tactile-fan version   prints the version
//   tactile-fan check     prints what the fans report (reads only, needs no root)
//   tactile-fan hold      reads "<fan> <rpm>" or "<fan> auto" lines from stdin until it ends
//
// Speeds are kept inside the range each fan reports. When stdin closes (Tactile quit or crashed), when nothing
// arrives for 15 seconds (Tactile hangs), or on a signal, every fan goes back to macOS.
#include <IOKit/IOKitLib.h>
#include <math.h>
#include <poll.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define VERSION "1"
#define MAX_FANS 4
#define QUIET_MS 15000

typedef struct { uint8_t major, minor, build, reserved; uint16_t release; } Vers;
typedef struct { uint16_t version, length; uint32_t cpu, gpu, mem; } Limit;
typedef struct { uint32_t size, type; uint8_t attributes; } Info;
typedef struct {
    uint32_t key; Vers vers; Limit limit; Info info;
    uint8_t result, status, data8; uint32_t data32; uint8_t bytes[32];
} Param;

static io_connect_t conn;
static volatile sig_atomic_t stop;
static int fans, unlocked;
static int held[MAX_FANS];
static float low[MAX_FANS], high[MAX_FANS];

static uint32_t cc(const char *s) { return (uint32_t)(uint8_t)s[0] << 24 | (uint32_t)(uint8_t)s[1] << 16 | (uint32_t)(uint8_t)s[2] << 8 | (uint8_t)s[3]; }

static int call(Param *in, Param *out) {
    size_t n = sizeof *out;
    memset(out, 0, n);
    return IOConnectCallStructMethod(conn, 2, in, sizeof *in, out, &n) == kIOReturnSuccess && out->result == 0;
}
static int info(const char *key, Info *i) {
    Param in = {0}, out;
    in.key = cc(key); in.data8 = 9;
    if (!call(&in, &out) || out.info.size == 0 || out.info.size > 32) return 0;
    *i = out.info; return 1;
}
static int get(const char *key, uint8_t *b, Info *i) {
    if (!info(key, i)) return 0;
    Param in = {0}, out;
    in.key = cc(key); in.info.size = i->size; in.data8 = 5;
    if (!call(&in, &out)) return 0;
    memcpy(b, out.bytes, 32); return 1;
}
static int put(const char *key, const uint8_t *b, uint32_t size) {
    Param in = {0}, out;
    in.key = cc(key); in.info.size = size; in.data8 = 6;
    memcpy(in.bytes, b, size);
    return call(&in, &out);
}
static float number(const char *key) {
    uint8_t b[32]; Info i;
    if (!get(key, b, &i)) return NAN;
    if (i.type == cc("flt ") && i.size == 4) { float f; memcpy(&f, b, 4); return f; }
    if (i.type == cc("fpe2") && i.size == 2) return (float)(b[0] << 8 | b[1]) / 4;
    float v = 0; for (uint32_t k = 0; k < i.size; k++) v = v * 256 + b[k];
    return v;
}
static int byte(const char *key, uint8_t v) {
    uint8_t b[32] = {0}; Info i;
    if (!info(key, &i) || i.size != 1) return 0;
    b[0] = v; return put(key, b, 1);
}
static void name(char *k, int fan, const char *what) { snprintf(k, 5, "F%d%s", fan, what); }
static void mode_key(char *k, int fan) {
    Info i; name(k, fan, "Md");
    if (!info(k, &i)) name(k, fan, "md"); // some Macs spell it small
}

static int take(int fan) {
    char k[5]; mode_key(k, fan);
    if (byte(k, 1) && number(k) == 1) return 1;
    // Newer Macs keep hold of the fans until asked to let go, and take a few seconds to do it.
    if (!byte("Ftst", 1)) return 0;
    unlocked = 1;
    for (int t = 0; t < 60 && !stop; t++) {
        usleep(100000);
        if (byte(k, 1) && number(k) == 1) return 1;
    }
    return 0;
}
static int release(int fan) {
    char k[5]; mode_key(k, fan);
    int ok = byte(k, 0);
    held[fan] = !ok;
    int any = 0; for (int f = 0; f < fans; f++) any |= held[f];
    if (!any && unlocked && byte("Ftst", 0)) unlocked = 0;
    return ok;
}
static void release_all(void) {
    for (int t = 0; t < 5; t++) {
        int left = 0;
        for (int f = 0; f < fans; f++) if (held[f] && !release(f)) left = 1;
        if (!left) return;
        usleep(200000);
    }
}
static int set(int fan, float rpm) {
    char k[5]; uint8_t b[32] = {0}; Info i;
    rpm = fminf(fmaxf(rpm, low[fan]), high[fan]);
    char m[5]; mode_key(m, fan);
    if (!held[fan] || number(m) != 1) {
        held[fan] = 1; // from here on it must be given back, even if this fails half way
        if (!take(fan)) { release(fan); return 0; }
    }
    name(k, fan, "Tg");
    if (!info(k, &i)) return 0;
    if (i.type == cc("flt ") && i.size == 4) memcpy(b, &rpm, 4);
    else if (i.type == cc("fpe2") && i.size == 2) { int v = (int)(rpm * 4); b[0] = v >> 8; b[1] = v & 255; }
    else return 0;
    return put(k, b, i.size);
}
static void on_signal(int s) { (void)s; stop = 1; }

static void line(char *s) {
    char *end; long fan = strtol(s, &end, 10);
    if (end == s || fan < 0 || fan >= fans) return;
    while (*end == ' ') end++;
    int ok;
    if (!strcmp(end, "auto")) ok = held[fan] ? release((int)fan) : 1;
    else {
        char *stopped; float rpm = strtof(end, &stopped);
        if (stopped == end || *stopped || !isfinite(rpm)) return;
        ok = set((int)fan, rpm);
    }
    printf("%ld %s\n", fan, ok ? "ok" : "no"); fflush(stdout);
}

int main(int argc, char **argv) {
    if (argc != 2) return 64;
    if (!strcmp(argv[1], "version")) { puts(VERSION); return 0; }
    int hold = !strcmp(argv[1], "hold");
    if (!hold && strcmp(argv[1], "check")) return 64;

    io_service_t s = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("AppleSMC"));
    if (!s || IOServiceOpen(s, mach_task_self(), 0, &conn) != kIOReturnSuccess) return 69;
    float n = number("FNum");
    fans = isfinite(n) ? (int)n : 0;
    if (fans > MAX_FANS) fans = MAX_FANS;
    for (int f = 0; f < fans; f++) {
        char k[5];
        name(k, f, "Mn"); low[f] = number(k);
        name(k, f, "Mx"); high[f] = number(k);
        if (!isfinite(low[f]) || !isfinite(high[f]) || low[f] < 0 || high[f] <= low[f] || high[f] > 12000) return 65;
    }
    if (!hold) {
        Info i; char k[5], a[5], t[5];
        printf("param %zu bytes, %d fans, Ftst %s\n", sizeof(Param), fans, info("Ftst", &i) ? "yes" : "no");
        for (int f = 0; f < fans; f++) {
            mode_key(k, f); name(a, f, "Ac"); name(t, f, "Tg");
            printf("fan %d: %.0f rpm, range %.0f-%.0f, target %.0f, %s %.0f\n", f, number(a), low[f], high[f], number(t), k, number(k));
        }
        return 0;
    }

    if (geteuid() != 0 || !fans) return 77;
    signal(SIGTERM, on_signal); signal(SIGINT, on_signal); signal(SIGHUP, on_signal); signal(SIGPIPE, SIG_IGN);
    char buf[256]; size_t used = 0;
    while (!stop) {
        struct pollfd p = { .fd = 0, .events = POLLIN };
        int r = poll(&p, 1, QUIET_MS);
        if (r <= 0) { if (r == 0) { release_all(); continue; } break; }
        ssize_t got = read(0, buf + used, sizeof buf - 1 - used);
        if (got <= 0) break;
        used += (size_t)got; buf[used] = 0;
        char *start = buf, *nl;
        while ((nl = strchr(start, '\n'))) { *nl = 0; line(start); start = nl + 1; }
        used = strlen(start); memmove(buf, start, used + 1);
        if (used >= sizeof buf - 1) used = 0;
    }
    release_all();
    return 0;
}

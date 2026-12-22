/* Des: key logic (same key map as ru-keys-shor.ahk)
   Flo: key event > double-tap check > out(combo) */
#include <stdio.h>
#include "ut-keys-func.h"

static void (*out)(const char *);
static unsigned long prior;
static long prior_ms, home_due;
static int grave, grave_used;

static const struct { unsigned long key; const char *keys; } TAP[] = {
    {XK_F1, "^f"}, {XK_F2, "^h"}, {XK_F3, "^s"}, {XK_F4, "^+v"},
    {XK_F5, "^x"}, {XK_F6, "^a"}, {XK_F7, "^c"}, {XK_F8, "^v"},
    {XK_F9, "^z"}, {XK_F10, "^y"}, {XK_F11, "^w"}, {XK_Print, "^l"},
    {XK_Scroll_Lock, "^+{Tab}"}, {XK_Pause, "^{Tab}"},
    {XK_Prior, "!{Tab}"}, {XK_Next, "!+{Tab}"}, {XK_Insert, "^{F5}"},
};

void kf_init(void (*fn)(const char *))
{
    out = fn;
    prior = 0; prior_ms = 0; home_due = -1; grave = grave_used = 0;
}

/* true if the previous hotkey was the same one, less than TAPS_MS ago */
static int dbl(unsigned long id, long ms)
{
    int yes = prior == id && ms - prior_ms < TAPS_MS;
    prior = id; prior_ms = ms;
    return yes;
}

static int is_modifier(unsigned long k) { return k >= XK_Shift_L && k <= XK_Hyper_R && k != XK_Caps_Lock; }

void kf_press(unsigned long key, unsigned mods, long ms)
{
    if (grave && key != XK_grave) {
        if (is_modifier(key)) return;
        if (!mods && key >= XK_1 && key <= XK_6) {
            char c[8];
            snprintf(c, sizeof c, "^!%c", (char)key);
            grave_used = 1;
            out(c);
        } else {                        /* fast typing: give both keys back */
            if (!grave_used) out("{`}");
            grave_used = 1;
            out("REPLAY");
        }
        return;
    }
    if (key == XK_Caps_Lock) {
        if (mods & M_OTHER) return;
        int shift = mods & M_SHIFT;
        if (dbl(shift ? key + 0x100000 : key, ms)) out(shift ? "+a" : "a");
        return;
    }
    if (mods) return;                   /* hotkeys are unmodified keys only */
    if (key == XK_Escape) {
        if (dbl(key, ms)) out("!{F4}");
    } else if (key == XK_F12) {
        out(dbl(key, ms) ? "^+t" : "^t");
    } else if (key == XK_End) {
        if (dbl(key, ms)) { prior = 0; out("RUN"); } else out("!{Right}");
    } else if (key == XK_Home) {
        dbl(key, ms);
        if (home_due >= 0 && ms < home_due) { home_due = -1; out("^+i"); }
        else home_due = 0;              /* held: timer starts on release */
    } else if (key == XK_Menu) {
        dbl(key, ms);
        out("GUIDE");
    } else if (key == XK_grave) {
        dbl(key, ms);
        grave = 1; grave_used = 0;
    } else {
        for (size_t i = 0; i < sizeof TAP / sizeof *TAP; i++)
            if (TAP[i].key == key) { dbl(key, ms); out(TAP[i].keys); return; }
    }
}

void kf_release(unsigned long key, long ms)
{
    if (key == XK_Home && home_due == 0) home_due = ms + HDBL_MS;
    if (key == XK_grave && grave) {
        grave = 0;
        if (!grave_used) out("{`}");
    }
}

void kf_tick(long ms)
{
    if (home_due > 0 && ms >= home_due) { home_due = -1; out("!{Left}"); }
}

long kf_deadline(void) { return home_due > 0 ? home_due : -1; }
int kf_grave_held(void) { return grave; }

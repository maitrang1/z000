/* Des: key logic (same key map as ru-keys-shor.ahk)
   Flo: key event > double-tap check > out(combo) */
#include <stdio.h>
#include <string.h>
#include "ut-keys-func.h"

static void (*out)(const char *);
static unsigned long prior;
static long prior_ms, home_due, nav_ms, del_ms, next_due;
static int del_armed, nav_back, nav_twice;
static int grave, grave_used;

static const struct { unsigned long key; const char *keys; } TAP[] = {
    {XK_F1, "^f"}, {XK_F2, "^h"}, {XK_F3, "^s"}, {XK_F4, "^+v"},
    {XK_F5, "^x"}, {XK_F6, "^a"}, {XK_F7, "^c"}, {XK_F8, "^v"},
    {XK_F9, "^z"}, {XK_F10, "^y"}, {XK_F11, "^w"}, {XK_Print, "^l"},
    {XK_Scroll_Lock, "^+{Tab}"}, {XK_Pause, "^{Tab}"},
    {XK_Prior, "!{Tab}"}, {XK_Next, "!+{Tab}"}, {XK_Insert, "^{F5}"},
};

/* browser (any other app), Lite XL, terminal, Claude Code. {Key} = the key itself,
   where the app has no such action or the combo would hurt (Ctrl+S freezes, Ctrl+Z suspends) */
static const char *const MAP[][4] = {
    {"^f", "^f", "{F1}", "{F1}"},
    {"^h", "^r", "{F2}", "{F2}"},
    {"^s", "^s", "{F3}", "{F3}"},
    {"^+v", "^v", "^+v", "^+v"},
    {"^x", "^x", "{F5}", "{F5}"},
    {"^a", "^a", "{F6}", "{F6}"},
    {"^c", "^c", "^+c", "^+c"},
    {"^v", "^v", "^+v", "^+v"},
    {"^z", "^z", "^+{minus}", "^+{minus}"},
    {"^y", "^y", "{F10}", "{F10}"},
    {"^w", "^w", "{F11}", "{F11}"},
    {"^t", "^n", "{F12}", "{F12}"},
    {"^+t", "", "", ""},
    {"^l", "^p", "{Print}", "{Print}"},
    {"^+{Tab}", "^+{Tab}", "{Scroll_Lock}", "{Scroll_Lock}"},
    {"^{Tab}", "^{Tab}", "{Pause}", "{Pause}"},
    {"^{F5}", "{Insert}", "{Insert}", "{Insert}"},
    {"!{Left}", "{Home}", "{Home}", "{Home}"},
    {"^+i", "", "", ""},
    {"!{Right}", "{End}", "{End}", "{End}"},
};

const char *kf_map(enum kf_app app, const char *combo)
{
    if (app >= APP_FILES) app = APP_OTHER;
    for (size_t i = 0; i < sizeof MAP / sizeof *MAP; i++)
        if (!strcmp(MAP[i][0], combo)) return MAP[i][app];
    return combo;
}

/* never in Files or an editor: select all would take the files or the whole document */
const char *kf_clear(enum kf_app app)
{
    if (app == APP_TERM) return "^e ^u";
    if (app == APP_CC) return "^e ^u ^u ^u ^u ^u ^u ^u ^u"; /* one per input line */
    return app == APP_OTHER ? "^a {Delete}" : "";
}

void kf_init(void (*fn)(const char *))
{
    out = fn;
    prior = 0; prior_ms = 0; home_due = -1; grave = grave_used = 0; nav_ms = -1; del_ms = -1; del_armed = 0;
    next_due = -1; nav_twice = 0;
}

/* true if the previous hotkey was the same one, less than TAPS_MS ago */
static int dbl(unsigned long id, long ms)
{
    int yes = prior == id && ms - prior_ms < TAPS_MS;
    prior = id; prior_ms = ms;
    return yes;
}

static int is_modifier(unsigned long k) { return k >= XK_Shift_L && k <= XK_Hyper_R && k != XK_Caps_Lock; }

static int is_nav(unsigned long k) { return k == XK_Control_R; } /* the desktop key */

/* an RCtrl tap still waiting for its pair was a single one: do it now */
static void flush(void)
{
    if (next_due > 0 || nav_twice) out("NEXT");
    next_due = -1; nav_twice = 0;
}

void kf_cancel(void) { flush(); nav_ms = -1; del_ms = -1; del_armed = 0; }

void kf_press(unsigned long key, unsigned mods, long ms)
{
    if (is_nav(key)) {
        nav_ms = ms; nav_back = (mods & M_SHIFT) != 0;
        if (nav_back) flush();
        else if (next_due > 0) { nav_twice = 1; next_due = -1; }
        return;
    }
    if (key == XK_Shift_L || key == XK_Shift_R) nav_back = 1; /* Shift+RCtrl: back */
    else { flush(); nav_ms = -1; }      /* any other key ends the tap */
    if (key == XK_Delete && !mods && !grave) {    /* not grabbed: Del keeps deleting */
        del_armed = del_ms >= 0 && ms - del_ms < DELS_MS;
        del_ms = del_armed ? -1 : ms;
        return;
    }
    del_ms = -1;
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
    if (key == XK_Delete && del_armed) { del_armed = 0; out("CLEAR"); }
    if (is_nav(key)) {
        if (nav_ms < 0 || ms - nav_ms >= HOLD_MS) flush();
        else if (nav_back) out("PREV");
        else if (nav_twice) { nav_twice = 0; out("ROW"); }
        else next_due = ms + PAIR_MS;    /* wait for a second tap */
        nav_ms = -1;
    }
    if (key == XK_Home && home_due == 0) home_due = ms + HDBL_MS;
    if (key == XK_grave && grave) {
        grave = 0;
        if (!grave_used) out("{`}");
    }
}

void kf_tick(long ms)
{
    if (home_due > 0 && ms >= home_due) { home_due = -1; out("!{Left}"); }
    if (next_due > 0 && ms >= next_due) flush();
}

long kf_deadline(void)
{
    if (next_due > 0 && (home_due <= 0 || next_due < home_due)) return next_due;
    return home_due > 0 ? home_due : -1;
}
int kf_grave_held(void) { return grave; }

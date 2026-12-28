/* Des: key logic of the one-tap shortcuts, no X calls, so it can be tested */
#ifndef UT_KEYS_FUNC_H
#define UT_KEYS_FUNC_H
#include <X11/keysym.h>

#define TAPS_MS 300 /* double-tap window */
#define HDBL_MS 200 /* wait for a second Home tap */
#define DELS_MS 400 /* Del Del window */
#define PAIR_MS 200 /* wait for a second RCtrl tap */
#define HOLD_MS 500 /* longer than this, RCtrl is not a tap */
#define M_SHIFT 1u
#define M_OTHER 2u  /* Ctrl, RCtrl, Alt or Super */

/* the focused app: the same action needs other keys there */
enum kf_app { APP_OTHER, APP_LITE, APP_TERM, APP_CC, APP_FILES, APP_EDIT };
const char *kf_map(enum kf_app app, const char *combo); /* "" = send nothing */
const char *kf_clear(enum kf_app app); /* combos, space separated; "" = off */

/* out() gets AHK-style combos ("^+{Tab}"), or "RUN" / "GUIDE" / "REPLAY" / "CLEAR" / "NEXT" / "PREV" / "ROW" (desktop) */
void kf_init(void (*out)(const char *));
void kf_press(unsigned long key, unsigned mods, long ms);
void kf_release(unsigned long key, long ms);
void kf_tick(long ms);
void kf_cancel(void);    /* a click: RCtrl is not a tap */
long kf_deadline(void); /* -1 = no timer */
int  kf_grave_held(void);
#endif

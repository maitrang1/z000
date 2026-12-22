/* Des: key logic of the one-tap shortcuts, no X calls, so it can be tested */
#ifndef UT_KEYS_FUNC_H
#define UT_KEYS_FUNC_H
#include <X11/keysym.h>

#define TAPS_MS 300 /* double-tap window */
#define HDBL_MS 200 /* wait for a second Home tap */
#define M_SHIFT 1u
#define M_OTHER 2u  /* Ctrl, Alt or Super */

/* out() gets AHK-style combos ("^+{Tab}"), or "RUN" / "GUIDE" / "REPLAY" */
void kf_init(void (*out)(const char *));
void kf_press(unsigned long key, unsigned mods, long ms);
void kf_release(unsigned long key, long ms);
void kf_tick(long ms);
long kf_deadline(void); /* -1 = no timer */
int  kf_grave_held(void);
#endif

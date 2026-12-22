/* Des: one-tap shortcuts on unused keys (Linux/X11 port of ru-keys-shor.ahk)
   Flo: grab keys (hides them from apps) > XInput2 raw events > logic > XTest send
   I/O: key presses > shortcuts sent to the active window, End x2 closes apps and shuts down (cancelable) */
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/select.h>
#include <time.h>
#include <unistd.h>
#include <X11/Xlib.h>
#include <X11/XKBlib.h>
#include <X11/extensions/XInput2.h>
#include <X11/extensions/XTest.h>
#include "ut-keys-func.h"

static Display *d;
static Window root;
static KeyCode last_code;
static unsigned last_state;

static const unsigned long GRAB[] = {
    XK_F1, XK_F2, XK_F3, XK_F4, XK_F5, XK_F6, XK_F7, XK_F8, XK_F9, XK_F10, XK_F11, XK_F12,
    XK_Print, XK_Scroll_Lock, XK_Pause, XK_Prior, XK_Next, XK_Insert, XK_Home, XK_End,
    XK_Menu, XK_grave,
};
#define N_GRAB (sizeof GRAB / sizeof *GRAB)
static const unsigned LOCKS[] = {0, LockMask, Mod2Mask, LockMask | Mod2Mask};

static const char GUIDE[] =
"  Esc x2  Close Window     PrtScr  Address Bar\n"
"  Scroll  Prev Tab         Pause   Next Tab\n"
"  PageUp  App Forward      PageDn  App Backward\n"
"  Insert  Hard Refresh     Menu    This Guide\n\n"
"  F1      Find             F2      Find Replace\n"
"  F3      Save             F4      Plain Paste\n"
"  F5      Cut              F6      Select All\n"
"  F7      Copy             F8      Paste\n"
"  F9      Undo             F10     Redo\n"
"  F11     Close Tab        F12     New Tab\n"
"                           F12 x2  Re-Open Tab\n\n"
"  Home    Backward         Home x2 DevTools\n"
"  End     Forward          End x2  SHUTDOWN\n"
"  Backtick + 1~6  Heading 1-6\n";

static long now_ms(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return t.tv_sec * 1000L + t.tv_nsec / 1000000L;
}

static void grab_one(KeyCode c, int on)
{
    if (!c) return;
    for (int i = 0; i < 4; i++)
        if (on) XGrabKey(d, c, LOCKS[i], root, False, GrabModeAsync, GrabModeAsync);
        else XUngrabKey(d, c, LOCKS[i], root);
}

static void fake(KeySym s, Bool down)
{
    KeyCode c = XKeysymToKeycode(d, s);
    if (c) XTestFakeKeyEvent(d, c, down, 0);
}

static void stroke(KeyCode c, int ctrl, int shift, int alt)
{
    int grabbed = 0;
    for (size_t i = 0; i < N_GRAB; i++)
        if (XKeysymToKeycode(d, GRAB[i]) == c) grabbed = !(ctrl || shift || alt);
    XUngrabKeyboard(d, CurrentTime);    /* or our own grab gets the keys */
    if (grabbed) grab_one(c, 0);
    if (ctrl) fake(XK_Control_L, True);
    if (shift) fake(XK_Shift_L, True);
    if (alt) fake(XK_Alt_L, True);
    XTestFakeKeyEvent(d, c, True, 0);
    XTestFakeKeyEvent(d, c, False, 0);
    if (alt) fake(XK_Alt_L, False);
    if (shift) fake(XK_Shift_L, False);
    if (ctrl) fake(XK_Control_L, False);
    XSync(d, False);
    if (grabbed) grab_one(c, 1);
}

static void spawn(char *const argv[])
{
    if (fork() == 0) {
        close(ConnectionNumber(d));
        execvp(argv[0], argv);
        _exit(127);
    }
}

static void send(const char *k)
{
    if (!strcmp(k, "RUN")) {
        XUngrabKeyboard(d, CurrentTime);
        char *a[] = {"xterm", "-name", "shutx", "-title", "Shut down", "-geometry", "56x18", "-e", "sh", "-c",
            "/home/de01/z000/x000/c000/v000/n000/mc-mach-clos/zig-out/bin/mc-mach-clos || read x", NULL};
        spawn(a);
    } else if (!strcmp(k, "GUIDE")) {
        XUngrabKeyboard(d, CurrentTime);
        char *a[] = {"xterm", "-title", "ShortKey Guide (Enter to close)", "-geometry", "52x20",
            "-e", "sh", "-c", "printf '%s' \"$1\"; read x", "sh", (char *)GUIDE, NULL};
        spawn(a);
    } else if (!strcmp(k, "REPLAY")) {
        stroke(last_code, 0, (last_state & ShiftMask) != 0, 0);
    } else {
        int ctrl = 0, shift = 0, alt = 0;
        for (; *k == '^' || *k == '+' || *k == '!'; k++)
            if (*k == '^') ctrl = 1; else if (*k == '+') shift = 1; else alt = 1;
        char name[16];
        if (*k == '{') snprintf(name, sizeof name, "%.*s", (int)strlen(k) - 2, k + 1);
        else snprintf(name, sizeof name, "%s", k);
        KeySym s = !strcmp(name, "`") ? XK_grave : XStringToKeysym(name);
        KeyCode c = XKeysymToKeycode(d, s);
        if (c) stroke(c, ctrl, shift, alt);
    }
    if (kf_grave_held())                /* keep digits away from the app */
        XGrabKeyboard(d, root, False, GrabModeAsync, GrabModeAsync, CurrentTime);
    XFlush(d);
}

static int is_xtest(int id)
{
    int n, yes = 0;
    XIDeviceInfo *info = XIQueryDevice(d, id, &n);
    if (info) { yes = strstr(info->name, "XTEST") != NULL; XIFreeDeviceInfo(info); }
    return yes;
}

static int on_error(Display *dp, XErrorEvent *e)
{
    char msg[128];
    XGetErrorText(dp, e->error_code, msg, sizeof msg);
    fprintf(stderr, "ks-keys-shor: %s (request %d)\n", msg, e->request_code);
    return 0;
}

int main(void)
{
    int xi_op, ev, err, major = 2, minor = 1;
    d = XOpenDisplay(NULL);
    if (!d) { fputs("ks-keys-shor: no X display\n", stderr); return 1; }
    if (!XQueryExtension(d, "XInputExtension", &xi_op, &ev, &err) || XIQueryVersion(d, &major, &minor)) {
        fputs("ks-keys-shor: XInput 2.1 missing\n", stderr); return 1;
    }
    root = DefaultRootWindow(d);
    signal(SIGCHLD, SIG_IGN);
    XSetErrorHandler(on_error);
    for (size_t i = 0; i < N_GRAB; i++) grab_one(XKeysymToKeycode(d, GRAB[i]), 1);

    unsigned char bits[XIMaskLen(XI_LASTEVENT)] = {0};
    XISetMask(bits, XI_RawKeyPress);
    XISetMask(bits, XI_RawKeyRelease);
    XIEventMask mask = {XIAllMasterDevices, sizeof bits, bits};
    XISelectEvents(d, root, &mask, 1);
    XFlush(d);
    kf_init(send);

    for (;;) {
        while (XPending(d)) {
            XEvent e;
            XNextEvent(d, &e);          /* grabbed core events are just dropped */
            if (e.type == MappingNotify) { XRefreshKeyboardMapping(&e.xmapping); continue; }
            if (e.xcookie.type != GenericEvent || e.xcookie.extension != xi_op) continue;
            if (!XGetEventData(d, &e.xcookie)) continue;
            XIRawEvent *r = e.xcookie.data;
            int type = e.xcookie.evtype, code = r->detail, source = r->sourceid;
            XFreeEventData(d, &e.xcookie);
            if (is_xtest(source)) continue; /* our own sends */
            KeySym s = XkbKeycodeToKeysym(d, code, 0, 0);
            if (type == XI_RawKeyRelease) { kf_release(s, now_ms()); if (s == XK_grave) XUngrabKeyboard(d, CurrentTime); }
            else {
                Window a, b; int x, y, wx, wy; unsigned state = 0;
                XQueryPointer(d, root, &a, &b, &x, &y, &wx, &wy, &state);
                last_code = code; last_state = state;
                unsigned mods = (state & ShiftMask ? M_SHIFT : 0) |
                                (state & (ControlMask | Mod1Mask | Mod4Mask) ? M_OTHER : 0);
                kf_press(s, mods, now_ms());
            }
            XFlush(d);
        }
        long due = kf_deadline(), wait = due < 0 ? -1 : due - now_ms();
        if (due >= 0 && wait <= 0) { kf_tick(now_ms()); continue; }
        struct timeval tv = {wait / 1000, (wait % 1000) * 1000};
        fd_set fds;
        FD_ZERO(&fds);
        FD_SET(ConnectionNumber(d), &fds);
        XFlush(d);
        if (select(ConnectionNumber(d) + 1, &fds, NULL, NULL, wait < 0 ? NULL : &tv) == 0) kf_tick(now_ms());
    }
}

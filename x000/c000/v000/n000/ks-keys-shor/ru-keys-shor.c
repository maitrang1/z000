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
#include <X11/Xutil.h>
#include <X11/extensions/XInput2.h>
#include <X11/extensions/XTest.h>
#include "ut-keys-func.h"

static Display *d;
static Window root;
static KeyCode last_code;
static unsigned last_state;
static int web;           /* front() saw a browser */

static const unsigned long GRAB[] = {
    XK_F1, XK_F2, XK_F3, XK_F4, XK_F5, XK_F6, XK_F7, XK_F8, XK_F9, XK_F10, XK_F11, XK_F12,
    XK_Print, XK_Scroll_Lock, XK_Pause, XK_Prior, XK_Next, XK_Insert, XK_Home, XK_End,
    XK_Menu, XK_grave,
};
#define N_GRAB (sizeof GRAB / sizeof *GRAB)
static const unsigned LOCKS[] = {0, LockMask, Mod2Mask, LockMask | Mod2Mask};

static const char GUIDE[] =
"  F# - TOP LESS-USED KEYS\n"
"  Escx2 __ Close Window  PrtScr _ Address Bar\n"
"  Scroll _ Prev Tab      Pause __ Next Tab\n"
"  PageUp _ App Forward   PageDn _ App Backward\n"
"  Insert _ Hard Refresh  Menu ___ This Guide\n\n"
"  F1 _____ Find          F2 _____ Find Replace\n"
"  F3 _____ Save          F4 _____ Plain Paste\n"
"  F5 _____ Cut           F6 _____ Select All\n"
"  F7 _____ Copy          F8 _____ Paste\n"
"  F9 _____ Undo          F10 ____ Redo\n"
"  F11 ____ Close Tab     F12 ____ New Tab\n"
"  Delx2 __ Clear Input   F12x2 __ Re-Open Tab\n"
"  Home ___ Backward      Homex2 _ DevTools\n"
"  End ____ Forward       Endx2 __ SHUTDOWN\n"
"  `+1~6 __ Heading 1-6\n\n"
"  WIN + # - NUMBER/LETTER\n"
"  A ______ Menu          RC+1~8 _ Desktop 1~8\n"
"  RCtrl __ Next Desktop  Sh+RC __ Prev Desktop\n"
"  E ______ Lite XL       F ______ Files\n"
"  C ______ Helium CL     M ______ Helium MT\n"
"  I ______ Helium ZZ     O ______ Helium OI\n"
"  L ______ Helium LH     S ______ Helium SO\n"
"  G ______ Helium DH     J ______ Helium TD\n"
"  V ______ Helium VL     B ______ Helium\n"
"  P ______ Screenshot    Q ______ Dictionary\n"
"  U ______ Task Manager  X ______ Calculator\n"
"  N ______ Note          H ______ Mousepad\n"
"  Y ______ Clipboard     T ______ Terminal\n"
"  Z ______ Claude Code   Enter __ New Terminal\n"
"  W ______ Wi-Fi         K ______ Keyboard\n"
"  R ______ Restart       D ______ Desktop\n";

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

static pid_t spawn(char *const argv[])
{
    pid_t pid = fork();
    if (pid == 0) {
        close(ConnectionNumber(d));
        execvp(argv[0], argv);
        _exit(127);
    }
    return pid;
}

static enum kf_app front(void)
{
    Atom type; int format; unsigned long n = 0, left; unsigned char *data = NULL;
    enum kf_app app = APP_OTHER;
    web = 0;
    if (XGetWindowProperty(d, root, XInternAtom(d, "_NET_ACTIVE_WINDOW", False), 0, 1, False,
                           AnyPropertyType, &type, &format, &n, &left, &data) || !data) return app;
    XClassHint hint = {0};
    if (n && XGetClassHint(d, *(Window *)data, &hint)) {
        const char *c = hint.res_class;
        if (!strcmp(c, "com.lite_xl.LiteXL")) app = APP_LITE;
        else if (!strcmp(c, "Claude")) app = APP_CC;
        else if (!strcmp(c, "Thunar")) app = APP_FILES;
        else if (strstr(c, "ousepad") || !strcmp(c, "Xfce4-notes")) app = APP_EDIT;
        else if (!strcmp(c, "XTerm") || !strcmp(c, "WifiKey")) app = APP_TERM;
        web = !strncmp(c, "he-", 3) || strstr(c, "elium") || strstr(c, "irefox") || strstr(c, "hrom");
        XFree(hint.res_name); XFree(hint.res_class);
    }
    XFree(data);
    return app;
}

static void combo(const char *k)
{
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

static long number(const char *name)
{
    Atom type; int format; unsigned long n = 0, left; unsigned char *data = NULL;
    long v = 0;
    if (XGetWindowProperty(d, root, XInternAtom(d, name, False), 0, 1, False, AnyPropertyType,
                           &type, &format, &n, &left, &data) || !data) return 0;
    if (n) v = *(long *)data;
    XFree(data);
    return v;
}

/* moves by step desktops, looping */
static void desktop(int step)
{
    long all = number("_NET_NUMBER_OF_DESKTOPS");
    if (all < 2) return;
    XEvent e = {0};
    e.xclient.type = ClientMessage;
    e.xclient.window = root;
    e.xclient.message_type = XInternAtom(d, "_NET_CURRENT_DESKTOP", False);
    e.xclient.format = 32;
    e.xclient.data.l[0] = (number("_NET_CURRENT_DESKTOP") + step + all) % all;
    XSendEvent(d, root, False, SubstructureNotifyMask | SubstructureRedirectMask, &e);
}

/* only the targets are read, never the clipboard's content */
static int image_copied(void)
{
    FILE *p = popen("timeout 1 xclip -selection clipboard -t TARGETS -o 2>/dev/null", "r");
    if (!p) return 0;
    char line[128];
    int yes = 0;
    while (fgets(line, sizeof line, p)) yes |= !strncmp(line, "image/", 6);
    pclose(p);
    return yes;
}

static void send(const char *k)
{
    if (!strcmp(k, "RUN")) {
        XUngrabKeyboard(d, CurrentTime);
        char *a[] = {"xterm", "-name", "shutx", "-title", "Shut down", "-geometry", "56x18", "-e", "sh", "-c",
            "/home/de01/z000/x000/c000/v000/n000/mc-mach-clos/zig-out/bin/mc-mach-clos || read x", NULL};
        spawn(a);
    } else if (!strcmp(k, "GUIDE")) {
        static pid_t guide;             /* Menu again closes it */
        XUngrabKeyboard(d, CurrentTime);
        if (guide > 0 && kill(guide, SIGTERM) == 0) { guide = 0; return; }
        char *a[] = {"xterm", "-name", "kguide", "-title", "SHORTCUTS GUIDE TABLE (enter to close)", "-fs", "16", "-b", "8", "-geometry", "48x34+1281+0",
            "-e", "sh", "-c", "printf '%s' \"$1\"; read x", "sh", (char *)GUIDE, NULL};
        guide = spawn(a);
    } else if (!strcmp(k, "REPLAY")) {
        stroke(last_code, 0, (last_state & ShiftMask) != 0, 0);
    } else if (!strcmp(k, "NEXT") || !strcmp(k, "PREV")) {
        desktop(k[0] == 'N' ? 1 : -1);
    } else if (!strcmp(k, "ROW")) {
        /* half the desktops on: same column, other row */
        desktop((int)number("_NET_NUMBER_OF_DESKTOPS") / 2);
    } else if (!strcmp(k, "CLEAR")) {
        char list[64];
        snprintf(list, sizeof list, "%s", kf_clear(front()));
        for (char *one = strtok(list, " "); one; one = strtok(NULL, " ")) combo(one);
    } else {
        enum kf_app app = front();
        const char *m = kf_map(app, k);
        /* Claude Code pastes an image with Ctrl+V; Ctrl+Shift+V pastes text only */
        if (app == APP_CC && !strcmp(m, "^+v") && image_copied()) m = "^v";
        /* F12 x2: the first tap opened a blank tab, so close it before reopening */
        if (web && !strcmp(k, "^+t")) combo("^w");
        combo(m);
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
    XISetMask(bits, XI_RawButtonPress);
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
            if (type == XI_RawButtonPress) { kf_cancel(); continue; }
            KeySym s = XkbKeycodeToKeysym(d, code, 0, 0);
            if (type == XI_RawKeyRelease) { kf_release(s, now_ms()); if (s == XK_grave) XUngrabKeyboard(d, CurrentTime); }
            else {
                Window a, b; int x, y, wx, wy; unsigned state = 0;
                XQueryPointer(d, root, &a, &b, &x, &y, &wx, &wy, &state);
                last_code = code; last_state = state;
                unsigned mods = (state & ShiftMask ? M_SHIFT : 0) |
                                (state & (ControlMask | Mod1Mask | Mod3Mask | Mod4Mask) ? M_OTHER : 0);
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

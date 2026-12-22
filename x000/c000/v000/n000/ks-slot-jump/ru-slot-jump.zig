//! ks-slot-jump N: focus the Nth pinned dock app (again = its next window), or open it.
//! Order comes from the docklike `pinned=` line, so re-pinning re-maps Alt+N.
const std = @import("std");

const Display = opaque {};
const Window = c_ulong;
const Atom = c_ulong;
const ClassHint = extern struct { name: ?[*:0]u8, class: ?[*:0]u8 };
const ClientMessage = extern struct {
    type: c_int,
    serial: c_ulong = 0,
    send_event: c_int = 1,
    display: *Display,
    window: Window,
    message_type: Atom,
    format: c_int = 32,
    data: [5]c_long,
};
const Event = extern union { client: ClientMessage, pad: [24]c_long };

extern fn XOpenDisplay(name: ?[*:0]const u8) ?*Display;
extern fn XCloseDisplay(d: *Display) c_int;
extern fn XDefaultRootWindow(d: *Display) Window;
extern fn XInternAtom(d: *Display, name: [*:0]const u8, only: c_int) Atom;
extern fn XGetWindowProperty(d: *Display, w: Window, prop: Atom, off: c_long, len: c_long, del: c_int, req: Atom, actual: *Atom, format: *c_int, count: *c_ulong, after: *c_ulong, data: *?[*]u8) c_int;
extern fn XGetClassHint(d: *Display, w: Window, hint: *ClassHint) c_int;
extern fn XSendEvent(d: *Display, w: Window, propagate: c_int, mask: c_long, ev: *Event) c_int;
extern fn XSetErrorHandler(handler: *const fn (*Display, *anyopaque) callconv(.c) c_int) ?*anyopaque;
extern fn XSync(d: *Display, discard: c_int) c_int;
extern fn XFree(data: *anyopaque) c_int;

const File = opaque {};
extern fn fopen(path: [*:0]const u8, mode: [*:0]const u8) ?*File;
extern fn fread(buf: [*]u8, size: usize, n: usize, f: *File) usize;
extern fn fclose(f: *File) c_int;
extern fn getenv(name: [*:0]const u8) ?[*:0]const u8;
extern fn setsid() c_int;
extern fn usleep(us: c_uint) c_int;
extern fn execl(path: [*:0]const u8, arg0: [*:0]const u8, ...) c_int;

/// A window can close between listing and reading it: ignore, don't die.
fn ignoreError(_: *Display, _: *anyopaque) callconv(.c) c_int {
    return 0;
}

fn readFile(path: [*:0]const u8, buf: []u8) ?[]const u8 {
    const f = fopen(path, "r") orelse return null;
    defer _ = fclose(f);
    return buf[0..fread(buf.ptr, 1, buf.len, f)];
}

/// Value of the first `key=` line (the main entry of a .desktop file comes first).
fn value(text: []const u8, key: []const u8) ?[]const u8 {
    var lines = std.mem.splitScalar(u8, text, '\n');
    while (lines.next()) |line| {
        if (std.mem.startsWith(u8, line, key)) return line[key.len..];
    }
    return null;
}

/// The Nth (1-based) entry of the `;` list.
fn nth(list: []const u8, n: usize) ?[]const u8 {
    var it = std.mem.tokenizeScalar(u8, list, ';');
    var i: usize = 1;
    while (it.next()) |id| : (i += 1) {
        if (i == n) return id;
    }
    return null;
}

/// Exec line without its %f/%U field codes.
fn command(exec: []const u8, buf: []u8) ?[:0]const u8 {
    var len: usize = 0;
    var i: usize = 0;
    while (i < exec.len) : (i += 1) {
        var c = exec[i];
        if (c == '%' and i + 1 < exec.len) {
            i += 1;
            if (exec[i] != '%') continue;
            c = '%';
        }
        if (len + 1 >= buf.len) return null;
        buf[len] = c;
        len += 1;
    }
    buf[len] = 0;
    return buf[0..len :0];
}

/// 32-bit window property; Xlib hands each item back as a C long.
fn prop(d: *Display, w: Window, name: [*:0]const u8, out: []c_ulong) []c_ulong {
    var actual: Atom = 0;
    var format: c_int = 0;
    var count: c_ulong = 0;
    var after: c_ulong = 0;
    var data: ?[*]u8 = null;
    if (XGetWindowProperty(d, w, XInternAtom(d, name, 0), 0, @intCast(out.len), 0, 0, &actual, &format, &count, &after, &data) != 0) return out[0..0];
    const raw = data orelse return out[0..0];
    defer _ = XFree(raw);
    if (format != 32) return out[0..0];
    const items: [*]const c_ulong = @ptrCast(@alignCast(raw));
    const n = @min(count, out.len);
    @memcpy(out[0..n], items[0..n]);
    return out[0..n];
}

fn hasClass(d: *Display, w: Window, class: []const u8) bool {
    var hint: ClassHint = .{ .name = null, .class = null };
    if (XGetClassHint(d, w, &hint) == 0) return false;
    defer {
        if (hint.name) |p| _ = XFree(p);
        if (hint.class) |p| _ = XFree(p);
    }
    const got = hint.class orelse return false;
    return std.ascii.eqlIgnoreCase(std.mem.span(got), class);
}

/// Index of the window to focus: the one after the active match, else the first match.
fn pick(matches: []const Window, active: Window) usize {
    for (matches, 0..) |w, i| {
        if (w == active) return (i + 1) % matches.len;
    }
    return 0;
}

fn send(d: *Display, w: Window, name: [*:0]const u8, first: c_long) void {
    const root = XDefaultRootWindow(d);
    var ev: Event = .{ .pad = @splat(0) };
    ev.client = .{ .type = 33, .display = d, .window = w, .message_type = XInternAtom(d, name, 0), .data = .{ first, 0, 0, 0, 0 } };
    // SubstructureNotify | SubstructureRedirect
    _ = XSendEvent(d, root, 0, (1 << 19) | (1 << 20), &ev);
}

fn focus(d: *Display, class: []const u8) bool {
    const root = XDefaultRootWindow(d);
    var all: [512]c_ulong = undefined;
    var matches: [512]c_ulong = undefined;
    var n: usize = 0;
    for (prop(d, root, "_NET_CLIENT_LIST", &all)) |w| {
        if (hasClass(d, w, class)) {
            matches[n] = w;
            n += 1;
        }
    }
    if (n == 0) return false;
    var one: [1]c_ulong = undefined;
    const act = prop(d, root, "_NET_ACTIVE_WINDOW", &one);
    const w = matches[pick(matches[0..n], if (act.len > 0) act[0] else 0)];
    const desk = prop(d, w, "_NET_WM_DESKTOP", &one);
    // 0xFFFFFFFF = sticky window, on every screen already
    var cur: [1]c_ulong = undefined;
    const here = prop(d, root, "_NET_CURRENT_DESKTOP", &cur);
    // 0xFFFFFFFF = sticky window, on every screen already
    const move = desk.len > 0 and desk[0] < 64 and here.len > 0 and desk[0] != here[0];
    if (move) send(d, root, "_NET_CURRENT_DESKTOP", @intCast(desk[0]));
    send(d, w, "_NET_ACTIVE_WINDOW", 2);
    if (move) {
        // Sloppy focus hands the new screen to the window under the mouse: ask again after that.
        _ = XSync(d, 0);
        _ = usleep(80_000);
        send(d, w, "_NET_ACTIVE_WINDOW", 2);
    }
    return true;
}

pub fn main(init: std.process.Init.Minimal) u8 {
    var args = init.args.iterate();
    _ = args.skip();
    const n = std.fmt.parseInt(usize, args.next() orelse "", 10) catch 0;
    const home = std.mem.span(getenv("HOME") orelse return 1);
    var path_buf: [1024]u8 = undefined;
    var rc_buf: [8192]u8 = undefined;
    var app_buf: [16384]u8 = undefined;
    var cmd_buf: [4096]u8 = undefined;

    const rc_path = std.fmt.bufPrintSentinel(&path_buf, "{s}/.config/xfce4/panel/docklike-3.rc", .{home}, 0) catch return 1;
    const rc = readFile(rc_path, &rc_buf) orelse return fail("no dock config");
    const id = nth(value(rc, "pinned=") orelse return fail("nothing pinned"), n) orelse return fail("usage: ks-slot-jump <position>");

    const user = std.fmt.bufPrintSentinel(&path_buf, "{s}/.local/share/applications/{s}.desktop", .{ home, id }, 0) catch return 1;
    const app = readFile(user, &app_buf) orelse blk: {
        const sys = std.fmt.bufPrintSentinel(&path_buf, "/usr/share/applications/{s}.desktop", .{id}, 0) catch return 1;
        break :blk readFile(sys, &app_buf) orelse return fail("no .desktop file for that position");
    };

    const d = XOpenDisplay(null) orelse return fail("no X display");
    _ = XSetErrorHandler(ignoreError);
    const found = focus(d, value(app, "StartupWMClass=") orelse id);
    _ = XSync(d, 0);
    _ = XCloseDisplay(d);
    if (found) return 0;

    const cmd = command(value(app, "Exec=") orelse return fail("no Exec line"), &cmd_buf) orelse return fail("Exec too long");
    _ = setsid();
    _ = execl("/bin/sh", "sh", "-c", cmd.ptr, @as(?[*:0]const u8, null));
    return fail("cannot start the app");
}

extern fn puts(s: [*:0]const u8) c_int;
fn fail(msg: [*:0]const u8) u8 {
    _ = puts(msg);
    return 1;
}

test "nth, value, command, pick" {
    const rc = "[user]\npinned=a;b;c;\n";
    try std.testing.expectEqualStrings("b", nth(value(rc, "pinned=").?, 2).?);
    try std.testing.expect(nth("a;b;", 3) == null);
    try std.testing.expect(nth("a;b;", 0) == null);
    var buf: [64]u8 = undefined;
    try std.testing.expectEqualStrings("thunar  100%", command("thunar %U 100%%", &buf).?);
    try std.testing.expectEqual(@as(usize, 1), pick(&.{ 5, 6 }, 5));
    try std.testing.expectEqual(@as(usize, 0), pick(&.{ 5, 6 }, 6));
    try std.testing.expectEqual(@as(usize, 0), pick(&.{ 5, 6 }, 9));
}

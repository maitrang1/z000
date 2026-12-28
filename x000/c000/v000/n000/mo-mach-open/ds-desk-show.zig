const std = @import("std");
const Disp = opaque {}; const Wind = c_ulong; const Atom = c_ulong;
const Mess = extern struct { kind: c_int = 33, seri: c_ulong = 0, sent: c_int = 1, disp: *Disp, wind: Wind, type: Atom, form: c_int = 32, data: [5]c_long };
const Evnt = extern union { mess: Mess, padz: [24]c_long };
extern fn XOpenDisplay(name: ?[*:0]const u8) ?*Disp;
extern fn XDefaultRootWindow(disp: *Disp) Wind;
extern fn XInternAtom(disp: *Disp, name: [*:0]const u8, only: c_int) Atom;
extern fn XSendEvent(disp: *Disp, wind: Wind, prop: c_int, mask: c_long, evnt: *Evnt) c_int;
extern fn XCloseDisplay(disp: *Disp) c_int;
const Hint = extern struct { name: ?[*:0]u8 = null, clas: ?[*:0]u8 = null };
pub const Rule = struct { clas: []const u8, desk: u32 };
extern fn XGetWindowProperty(disp: *Disp, wind: Wind, prop: Atom, offs: c_long, size: c_long, dele: c_int, want: Atom, type: *Atom, form: *c_int, count: *c_ulong, left: *c_ulong, data: *?[*]u8) c_int;
extern fn XGetClassHint(disp: *Disp, wind: Wind, hint: *Hint) c_int;
extern fn XSetErrorHandler(hand: *const fn (*Disp, *anyopaque) callconv(.c) c_int) ?*anyopaque;
extern fn XSync(disp: *Disp, drop: c_int) c_int;
extern fn XFree(data: *anyopaque) c_int;
fn mute(_: *Disp, _: *anyopaque) callconv(.c) c_int { return 0; }
fn send(disp: *Disp, wind: Wind, name: [*:0]const u8, valu: c_long) bool { const root = XDefaultRootWindow(disp); var evnt: Evnt = .{ .padz = @splat(0) }; evnt = .{ .mess = .{ .disp = disp, .wind = wind, .type = XInternAtom(disp, name, 0), .data = .{ valu, 2, 0, 0, 0 } } }; return XSendEvent(disp, root, 0, 0x180000, &evnt) != 0; }
fn read(disp: *Disp, wind: Wind, name: [*:0]const u8, buff: []c_ulong) []c_ulong { var kind: Atom = 0; var form: c_int = 0; var count: c_ulong = 0; var left: c_ulong = 0; var data: ?[*]u8 = null; if (XGetWindowProperty(disp, wind, XInternAtom(disp, name, 0), 0, @intCast(buff.len), 0, 0, &kind, &form, &count, &left, &data) != 0) return buff[0..0]; const have = data orelse return buff[0..0]; defer _ = XFree(have); if (form != 32) return buff[0..0]; const list: [*]const c_ulong = @ptrCast(@alignCast(have)); const size = @min(count, buff.len); @memcpy(buff[0..size], list[0..size]); return buff[0..size]; }
fn pass(disp: *Disp, rules: []const Rule, seen: []bool) void { var buff: [512]c_ulong = undefined; var one: [1]c_ulong = undefined; for (read(disp, XDefaultRootWindow(disp), "_NET_CLIENT_LIST", &buff)) |wind| { var hint: Hint = .{}; if (XGetClassHint(disp, wind, &hint) == 0) continue; defer { if (hint.name) |name| _ = XFree(name); if (hint.clas) |clas| _ = XFree(clas); } const clas = std.mem.span(hint.clas orelse continue); for (rules, seen) |rule, *mark| { if (!std.mem.eql(u8, rule.clas, clas)) continue; mark.* = true; const now = read(disp, wind, "_NET_WM_DESKTOP", &one); if (now.len == 1 and now[0] != rule.desk - 1) _ = send(disp, wind, "_NET_WM_DESKTOP", rule.desk - 1); } } _ = XSync(disp, 0); }
pub fn plac(iozz: std.Io, rules: []const Rule) bool { var seen: [64]bool = @splat(false); if (rules.len > seen.len) return false; const disp = XOpenDisplay(null) orelse return false; defer _ = XCloseDisplay(disp); _ = XSetErrorHandler(mute); var calm: u32 = 0; for (0..60) |_| { pass(disp, rules, seen[0..rules.len]); if (std.mem.indexOfScalar(bool, seen[0..rules.len], false) == null) calm += 1; if (calm > 10) return true; iozz.sleep(.fromSeconds(1), .awake) catch {}; } return calm > 0; }
pub fn show(desk: u32) bool { const disp = XOpenDisplay(null) orelse return false; defer _ = XCloseDisplay(disp); return send(disp, XDefaultRootWindow(disp), "_NET_CURRENT_DESKTOP", desk - 1); }

const std = @import("std");
const Disp = opaque {}; const Wind = c_ulong; const Atom = c_ulong;
const Mess = extern struct { kind: c_int, seri: c_ulong = 0, sent: c_int = 1, disp: *Disp, wind: Wind, type: Atom, form: c_int = 32, data: [5]c_long = .{ 0, 2, 0, 0, 0 } };
const Evnt = extern union { mess: Mess, padz: [24]c_long };
extern fn fopen(path: [*:0]const u8, mode: [*:0]const u8) ?*anyopaque;
extern fn fread(data: [*]u8, size: usize, coun: usize, file: *anyopaque) usize;
extern fn fclose(file: *anyopaque) c_int;
extern fn XOpenDisplay(name: ?[*:0]const u8) ?*Disp;
extern fn XDefaultRootWindow(disp: *Disp) Wind;
extern fn XInternAtom(disp: *Disp, name: [*:0]const u8, only: c_int) Atom;
extern fn XGetWindowProperty(disp: *Disp, wind: Wind, prop: Atom, offs: c_long, leng: c_long, delz: c_int, want: Atom, kind: *Atom, form: *c_int, coun: *c_ulong, rest: *c_ulong, data: *?[*]u8) c_int;
extern fn XSendEvent(disp: *Disp, wind: Wind, prop: c_int, mask: c_long, evnt: *Evnt) c_int;
extern fn XSetErrorHandler(hand: *const fn (*Disp, *anyopaque) callconv(.c) c_int) ?*anyopaque;
extern fn XSync(disp: *Disp, disc: c_int) c_int;
extern fn XFree(data: *anyopaque) c_int;
fn skipErro(_: *Disp, _: *anyopaque) callconv(.c) c_int { return 0; }
pub const Item = struct { wind: Wind, pidz: i32, name: []const u8 };
pub const Xwin = struct { disp: *Disp, root: Wind,
pub fn open() !Xwin { const disp = XOpenDisplay(null) orelse return error.BlokFail; _ = XSetErrorHandler(skipErro); return .{ .disp = disp, .root = XDefaultRootWindow(disp) }; }
fn nums(self: Xwin, aren: std.mem.Allocator, wind: Wind, name: [*:0]const u8) !?[]c_ulong { var kind: Atom = 0; var form: c_int = 0; var coun: c_ulong = 0; var rest: c_ulong = 0; var data: ?[*]u8 = null; if (XGetWindowProperty(self.disp, wind, XInternAtom(self.disp, name, 0), 0, 4096, 0, 0, &kind, &form, &coun, &rest, &data) != 0) return null; const byte = data orelse return null; defer _ = XFree(byte); if (form != 32) return null; const arry: [*]const c_ulong = @ptrCast(@alignCast(byte)); return try aren.dupe(c_ulong, arry[0..coun]); }
pub fn list(self: Xwin, aren: std.mem.Allocator, skip: []const []const u8) ![]Item { _ = XSync(self.disp, 0); const wins = try self.nums(aren, self.root, "_NET_CLIENT_LIST") orelse return error.BlokFail; var outz: std.ArrayList(Item) = .empty; const ancs = try ancsList(aren); for (wins) |wind| { if (try self.nums(aren, wind, "_NET_WM_DESKTOP")) |desk| if (desk.len > 0 and desk[0] & 0xffffffff == 0xffffffff) continue; const pids = try self.nums(aren, wind, "_NET_WM_PID") orelse continue; if (pids.len == 0) continue; const pidz: i32 = @intCast(pids[0]); if (std.mem.indexOfScalar(i32, ancs, pidz) != null) continue; const name = procName(aren, pidz); for (skip) |item| { if (std.mem.eql(u8, item, name)) break; } else try outz.append(aren, .{ .wind = wind, .pidz = pidz, .name = name }); } return outz.items; }
pub fn clos(self: Xwin, wind: Wind) void { var evnt: Evnt = .{ .padz = @splat(0) }; evnt = .{ .mess = .{ .kind = 33, .disp = self.disp, .wind = wind, .type = XInternAtom(self.disp, "_NET_CLOSE_WINDOW", 0) } }; _ = XSendEvent(self.disp, self.root, 0, 0x180000, &evnt); _ = XSync(self.disp, 0); }
};
fn readProc(aren: std.mem.Allocator, pidz: i32, leaf: []const u8) []const u8 { const path = std.fmt.allocPrintSentinel(aren, "/proc/{d}/{s}", .{ pidz, leaf }, 0) catch return ""; const file = fopen(path, "r") orelse return ""; defer _ = fclose(file); const buff = aren.alloc(u8, 4096) catch return ""; return buff[0..fread(buff.ptr, 1, buff.len, file)]; }
fn procName(aren: std.mem.Allocator, pidz: i32) []const u8 { return std.mem.trim(u8, readProc(aren, pidz, "comm"), "\n"); }
fn ancsList(aren: std.mem.Allocator) ![]i32 { var outz: std.ArrayList(i32) = .empty; var pidz: i32 = @intCast(std.os.linux.getpid()); while (pidz > 1) { try outz.append(aren, pidz); const stat = readProc(aren, pidz, "stat"); const endz = std.mem.lastIndexOfScalar(u8, stat, ')') orelse break; var itrz = std.mem.tokenizeScalar(u8, stat[endz + 1 ..], ' '); _ = itrz.next(); pidz = std.fmt.parseInt(i32, itrz.next() orelse break, 10) catch break; } return outz.items; }

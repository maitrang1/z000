const std = @import("std");
const clib = struct { pub const sqlite3 = opaque {}; pub const sqlite3_stmt = opaque {}; pub extern fn sqlite3_open(path: [*:0]const u8, outp: *?*sqlite3) c_int; pub extern fn sqlite3_close(hand: ?*sqlite3) c_int; pub extern fn sqlite3_busy_timeout(hand: ?*sqlite3, mill: c_int) c_int; pub extern fn sqlite3_exec(hand: ?*sqlite3, sqlz: [*:0]const u8, back: ?*const anyopaque, argz: ?*anyopaque, errz: ?*?[*:0]u8) c_int; pub extern fn sqlite3_prepare_v2(hand: ?*sqlite3, sqlz: [*:0]const u8, size: c_int, outp: *?*sqlite3_stmt, tail: ?*?[*:0]const u8) c_int; pub extern fn sqlite3_bind_text(stmz: ?*sqlite3_stmt, indx: c_int, text: [*]const u8, size: c_int, dest: ?*const anyopaque) c_int; pub extern fn sqlite3_bind_int64(stmz: ?*sqlite3_stmt, indx: c_int, numb: i64) c_int; pub extern fn sqlite3_step(stmz: ?*sqlite3_stmt) c_int; pub extern fn sqlite3_column_text(stmz: ?*sqlite3_stmt, indx: c_int) ?[*]const u8; pub extern fn sqlite3_column_bytes(stmz: ?*sqlite3_stmt, indx: c_int) c_int; pub extern fn sqlite3_column_int64(stmz: ?*sqlite3_stmt, indx: c_int) i64; pub extern fn sqlite3_finalize(stmz: ?*sqlite3_stmt) c_int; pub extern fn sqlite3_changes(hand: ?*sqlite3) c_int; };
const CONS = .{ .busy = 5000, .walz = "PRAGMA journal_mode=WAL;PRAGMA synchronous=NORMAL;" };
const TRAN: ?*const anyopaque = @ptrFromInt(std.math.maxInt(usize));
pub const Stmt = struct { hand: ?*clib.sqlite3_stmt = null,
pub fn text(self: *Stmt, indx: c_int, item: []const u8) !void { if (clib.sqlite3_bind_text(self.hand, indx, item.ptr, @intCast(item.len), TRAN) != 0) return error.SqliBind; }
pub fn intz(self: *Stmt, indx: c_int, numb: i64) !void { if (clib.sqlite3_bind_int64(self.hand, indx, numb) != 0) return error.SqliBind; }
pub fn step(self: *Stmt) !bool { const code = clib.sqlite3_step(self.hand); if (code == 100) return true; if (code == 101) return false; return error.SqliStep; }
pub fn colt(self: *Stmt, indx: c_int) []const u8 { const addr = clib.sqlite3_column_text(self.hand, indx) orelse return ""; return addr[0..@intCast(clib.sqlite3_column_bytes(self.hand, indx))]; }
pub fn coli(self: *Stmt, indx: c_int) i64 { return clib.sqlite3_column_int64(self.hand, indx); }
pub fn fini(self: *Stmt) void { if (self.hand != null) _ = clib.sqlite3_finalize(self.hand); self.hand = null; } };
pub const Dbzz = struct { hand: ?*clib.sqlite3 = null,
pub fn open(path: [:0]const u8) !Dbzz { var hand: ?*clib.sqlite3 = null; if (clib.sqlite3_open(path.ptr, &hand) != 0) { _ = clib.sqlite3_close(hand); return error.SqliOpen; } var self: Dbzz = .{ .hand = hand }; errdefer self.shut(); _ = clib.sqlite3_busy_timeout(hand, CONS.busy); try self.exec(CONS.walz); return self; }
pub fn shut(self: *Dbzz) void { if (self.hand != null) _ = clib.sqlite3_close(self.hand); self.hand = null; }
pub fn exec(self: *Dbzz, sqlz: [:0]const u8) !void { if (clib.sqlite3_exec(self.hand, sqlz.ptr, null, null, null) != 0) return error.SqliExec; }
pub fn prep(self: *Dbzz, sqlz: [:0]const u8) !Stmt { var hand: ?*clib.sqlite3_stmt = null; if (clib.sqlite3_prepare_v2(self.hand, sqlz.ptr, -1, &hand, null) != 0) return error.SqliPrep; return .{ .hand = hand }; }
pub fn rowz(self: *Dbzz) i64 { return clib.sqlite3_changes(self.hand); } };

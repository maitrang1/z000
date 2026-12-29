const std = @import("std");
const capi = struct { pub const sqlite3 = opaque {}; pub const sqlite3_stmt = opaque {}; pub extern fn sqlite3_open_v2(path: [*:0]const u8, outz: *?*sqlite3, flag: c_int, vfsz: ?[*:0]const u8) c_int; pub extern fn sqlite3_close(hand: ?*sqlite3) c_int; pub extern fn sqlite3_busy_timeout(hand: ?*sqlite3, mill: c_int) c_int; pub extern fn sqlite3_exec(hand: ?*sqlite3, sqlz: [*:0]const u8, back: ?*const anyopaque, argz: ?*anyopaque, errz: ?*?[*:0]u8) c_int; pub extern fn sqlite3_prepare_v2(hand: ?*sqlite3, sqlz: [*:0]const u8, lenz: c_int, outz: *?*sqlite3_stmt, tail: ?*?[*:0]const u8) c_int; pub extern fn sqlite3_bind_text(stmz: ?*sqlite3_stmt, indx: c_int, text: [*]const u8, lenz: c_int, dest: ?*const anyopaque) c_int; pub extern fn sqlite3_bind_int64(stmz: ?*sqlite3_stmt, indx: c_int, valu: i64) c_int; pub extern fn sqlite3_step(stmz: ?*sqlite3_stmt) c_int; pub extern fn sqlite3_column_text(stmz: ?*sqlite3_stmt, indx: c_int) ?[*]const u8; pub extern fn sqlite3_column_bytes(stmz: ?*sqlite3_stmt, indx: c_int) c_int; pub extern fn sqlite3_column_int64(stmz: ?*sqlite3_stmt, indx: c_int) i64; pub extern fn sqlite3_finalize(stmz: ?*sqlite3_stmt) c_int; };
const TRAN: ?*const anyopaque = @ptrFromInt(std.math.maxInt(usize));
pub const Stmt = struct { hand: ?*capi.sqlite3_stmt,
pub fn text(self: Stmt, indx: c_int, valu: []const u8) !void { if (capi.sqlite3_bind_text(self.hand, indx, valu.ptr, @intCast(valu.len), TRAN) != 0) return error.SqliBind; }
pub fn intz(self: Stmt, indx: c_int, valu: i64) !void { if (capi.sqlite3_bind_int64(self.hand, indx, valu) != 0) return error.SqliBind; }
pub fn step(self: Stmt) !bool { const retn = capi.sqlite3_step(self.hand); if (retn == 100) return true; if (retn == 101) return false; return error.SqliStep; }
pub fn colzText(self: Stmt, allo: std.mem.Allocator, indx: c_int) ![]const u8 { const ptrz = capi.sqlite3_column_text(self.hand, indx) orelse return ""; const lenz: usize = @intCast(capi.sqlite3_column_bytes(self.hand, indx)); return allo.dupe(u8, ptrz[0..lenz]); }
pub fn colzIntz(self: Stmt, indx: c_int) i64 { return capi.sqlite3_column_int64(self.hand, indx); }
pub fn fini(self: Stmt) void { _ = capi.sqlite3_finalize(self.hand); } };
pub const Dbzz = struct { hand: ?*capi.sqlite3,
pub fn open(path: [:0]const u8) !Dbzz { var hand: ?*capi.sqlite3 = null; if (capi.sqlite3_open_v2(path.ptr, &hand, 0x46, null) != 0) { _ = capi.sqlite3_close(hand); return error.SqliOpen; } const self: Dbzz = .{ .hand = hand }; _ = capi.sqlite3_busy_timeout(hand, 5000); return self; }
pub fn clos(self: Dbzz) void { _ = capi.sqlite3_close(self.hand); }
pub fn exec(self: Dbzz, sqlz: [:0]const u8) !void { if (capi.sqlite3_exec(self.hand, sqlz.ptr, null, null, null) != 0) return error.SqliExec; }
pub fn prep(self: Dbzz, sqlz: [:0]const u8) !Stmt { var hand: ?*capi.sqlite3_stmt = null; if (capi.sqlite3_prepare_v2(self.hand, sqlz.ptr, -1, &hand, null) != 0) return error.SqliPrep; return .{ .hand = hand }; } };

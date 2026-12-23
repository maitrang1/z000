const std = @import("std"); const sqlw = @import("sw-sqli-wrap.zig");
const MIGR = [_][:0]const u8{"CREATE TABLE evnt(iden INTEGER PRIMARY KEY,kind TEXT NOT NULL,name TEXT NOT NULL,stat TEXT NOT NULL,dayz INTEGER NOT NULL,time INTEGER NOT NULL);CREATE INDEX evnt_dayz ON evnt(kind,dayz);CREATE TABLE halt(time INTEGER NOT NULL,whyz TEXT NOT NULL);"};
pub const Stor = struct { dbzz: sqlw.Dbzz,
pub fn open(allo: std.mem.Allocator, path: [:0]const u8) !Stor { var dbzz = try sqlw.Dbzz.open(path); errdefer dbzz.close(); try dbzz.migr(allo, &MIGR); return .{ .dbzz = dbzz }; }
pub fn shut(self: *Stor) void { self.dbzz.close(); }
pub fn evntAddz(self: *Stor, kind: []const u8, name: []const u8, stat: []const u8, dayz: i64, time: i64) !void { var stmz = try self.dbzz.prep("INSERT INTO evnt(kind,name,stat,dayz,time) VALUES(?1,?2,?3,?4,?5);"); defer stmz.fini(); try stmz.bindText(1, kind); try stmz.bindText(2, name); try stmz.bindText(3, stat); try stmz.bindIntz(4, dayz); try stmz.bindIntz(5, time); _ = try stmz.step(); }
pub fn dayzTotl(self: *Stor, kind: []const u8, dayz: i64) !i64 { var stmz = try self.dbzz.prep("SELECT COUNT(*) FROM evnt WHERE kind=?1 AND dayz=?2;"); defer stmz.fini(); try stmz.bindText(1, kind); try stmz.bindIntz(2, dayz); return if (try stmz.step()) stmz.colzIntz(0) else 0; }
pub fn haltAddz(self: *Stor, whyz: []const u8, time: i64) !void { var stmz = try self.dbzz.prep("INSERT INTO halt(time,whyz) VALUES(?1,?2);"); defer stmz.fini(); try stmz.bindIntz(1, time); try stmz.bindText(2, whyz); _ = try stmz.step(); }
pub fn haltLast(self: *Stor) !i64 { var stmz = try self.dbzz.prep("SELECT COALESCE(MAX(time),0) FROM halt;"); defer stmz.fini(); return if (try stmz.step()) stmz.colzIntz(0) else 0; } };

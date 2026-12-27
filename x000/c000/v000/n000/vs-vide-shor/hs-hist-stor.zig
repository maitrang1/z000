const std = @import("std"); const cfgz = @import("cl-conf-load.zig"); const sqli = @import("sw-sqli-wrap.zig");
const MIGR = [_][:0]const u8{"CREATE TABLE vide(cars TEXT PRIMARY KEY, keyz TEXT NOT NULL, path TEXT NOT NULL, secs INTEGER NOT NULL, tsms INTEGER NOT NULL, dele INTEGER NOT NULL DEFAULT 0);"};
const SQLI = "INSERT INTO vide(cars,keyz,path,secs,tsms) VALUES(?1,?2,?3,?4,?5);";
const SQLO = "SELECT cars,path FROM vide WHERE dele=0 AND tsms<?1;";
const SQLD = "UPDATE vide SET dele=1 WHERE cars=?1;";
const SQLL = "SELECT datetime(tsms/1000,'unixepoch','localtime'),cars,path,secs,dele FROM vide ORDER BY tsms DESC LIMIT ?1;";
pub const Olds = struct { cars: []const u8, path: []const u8 };
pub fn open(ctxz: cfgz.Ctxz) !sqli.Dbzz { var dbzz = try sqli.Dbzz.open(try ctxz.allo.dupeSentinel(u8, try cfgz.join(ctxz, &.{ ctxz.data, "data.db" }), 0)); errdefer dbzz.clos(); try dbzz.migr(ctxz.allo, &MIGR); return dbzz; }
pub fn save(dbzz: *sqli.Dbzz, cars: []const u8, keyz: []const u8, path: []const u8, secs: i64, tsms: i64) !void { var stmz = try dbzz.prep(SQLI); defer stmz.fini(); try stmz.bindText(1, cars); try stmz.bindText(2, keyz); try stmz.bindText(3, path); try stmz.bindIntz(4, secs); try stmz.bindIntz(5, tsms); _ = try stmz.step(); }
pub fn olds(ctxz: cfgz.Ctxz, dbzz: *sqli.Dbzz, cutz: i64) ![]const Olds { var stmz = try dbzz.prep(SQLO); defer stmz.fini(); try stmz.bindIntz(1, cutz); var outp: std.ArrayList(Olds) = .empty; while (try stmz.step()) try outp.append(ctxz.allo, .{ .cars = try ctxz.allo.dupe(u8, stmz.colzText(0)), .path = try ctxz.allo.dupe(u8, stmz.colzText(1)) }); return outp.items; }
pub fn drop(dbzz: *sqli.Dbzz, cars: []const u8) !void { var stmz = try dbzz.prep(SQLD); defer stmz.fini(); try stmz.bindText(1, cars); _ = try stmz.step(); }
pub fn show(ctxz: cfgz.Ctxz, maxz: u32) !void { var dbzz = try open(ctxz); defer dbzz.clos(); var stmz = try dbzz.prep(SQLL); defer stmz.fini(); try stmz.bindIntz(1, maxz); while (try stmz.step()) cfgz.sayz(ctxz, "{s} | {s} | {s} | {d}s | {s}", .{ stmz.colzText(0), stmz.colzText(1), stmz.colzText(2), stmz.colzIntz(3), if (stmz.colzIntz(4) == 0) "kept" else "trashed" }); }

const std = @import("std"); const cfgz = @import("cl-conf-load.zig"); const expo = @import("ec-expo-copy.zig"); const schm = @import("ps-pack-schm.zig"); const veri = @import("cv-chek-veri.zig"); const make = @import("mp-make-pack.zig"); const logz = @import("ll-logz-line.zig");
const CONS = .{ .frst = 2027 };
fn one(ctxz: cfgz.Ctxz, item: schm.Pack) !u8 { const dirz = try schm.dirz(ctxz, item.year, item.vers); const resu = try veri.veri(ctxz, dirz, item.year); const okay = resu == .good and try veri.synced(ctxz, dirz); try schm.mark(ctxz, item.numb, okay); cfgz.sayz(ctxz, "{s}: {d} v{d} {s}", .{ if (resu == .good) "ok" else "bad", item.year, item.vers, if (okay) "checked and synced" else if (resu == .good) "checked, waits for cloud sync" else "check failed" }); return switch (resu) { .good => 0, .drif => 3, .fail => 1 }; }
pub fn chek(ctxz: cfgz.Ctxz, year: u32) !u8 { const item = try schm.last(ctxz, year) orelse { logz.logz("chek", .erro, "no package for that year", "", "run make first"); return 4; }; return one(ctxz, item); }
fn built(ctxz: cfgz.Ctxz, list: []const schm.Pack, year: u32) !bool { const endz = (try expo.daysz(ctxz, year + 1) - @as(i64, ctxz.conf.time_zone_hour) * 3600) * 1000; for (list) |item| if (item.year == year and item.tsms >= endz) return true; return false; }
pub fn runz(ctxz: cfgz.Ctxz, live: bool) !u8 {
const prev = try expo.yearNowz(ctxz) - 1; var code: u8 = 0;
if (prev >= CONS.frst and !try built(ctxz, try schm.list(ctxz), prev)) { if (live) code = try make.make(ctxz, prev) else cfgz.sayz(ctxz, "would make: {d}", .{prev}); } else cfgz.sayz(ctxz, "make: nothing due", .{});
var seen: u32 = 0; for (try schm.list(ctxz)) |item| { if (item.year == seen) continue; seen = item.year; if (item.okay) continue; if (live) code = @max(code, try one(ctxz, item)) else cfgz.sayz(ctxz, "would check: {d} v{d}", .{ item.year, item.vers }); }
if (!live) cfgz.sayz(ctxz, "dry run: nothing written (add --live)", .{}); return code; }

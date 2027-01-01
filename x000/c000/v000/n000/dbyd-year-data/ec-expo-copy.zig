const std = @import("std"); const cfgz = @import("cl-conf-load.zig"); const sqli = @import("sw-sqli-wrap.zig");
pub const Appz = struct { name: []const u8, pref: []const u8 };
pub const APPS = [_]Appz{ .{ .name = "dbph-prod-hist", .pref = "prod_hist" }, .{ .name = "dbpm-prod-matc", .pref = "prod_matc" }, .{ .name = "dbdh-deal-hist", .pref = "deal_hist" }, .{ .name = "dbuh-user-hist", .pref = "user_hist" }, .{ .name = "dbbh-blac-hist", .pref = "blac_hist" }, .{ .name = "dbbp-busi-pape", .pref = "busi_pape" }, .{ .name = "dbyr-year-repo", .pref = "year_repo" } };
pub const Rowz = struct { tabl: []const u8, numb: i64 };
pub const Expo = struct { rows: []const Rowz, miss: []const []const u8 };
const Span = struct { year: u32, endz: i64 };
fn fmtz(ctxz: cfgz.Ctxz, comptime text: []const u8, args: anytype) ![:0]const u8 { return std.fmt.allocPrintSentinel(ctxz.allo, text, args, 0); }
fn uriz(ctxz: cfgz.Ctxz, path: []const u8) ![]const u8 { var outz: std.ArrayList(u8) = .empty; try outz.appendSlice(ctxz.allo, if (path.len > 1 and path[1] == ':') "file:///" else "file:"); for (path) |byte| switch (byte) { '?', '#', '%' => try outz.print(ctxz.allo, "%{X:0>2}", .{byte}), '\\' => try outz.append(ctxz.allo, '/'), else => try outz.append(ctxz.allo, byte) }; try outz.appendSlice(ctxz.allo, "?mode=ro"); return outz.items; }
fn colm(ctxz: cfgz.Ctxz, dbzz: *sqli.Dbzz, sqlz: [:0]const u8) ![]const []const u8 { var list: std.ArrayList([]const u8) = .empty; var stmz = try dbzz.prep(sqlz); defer stmz.fini(); while (try stmz.step()) try list.append(ctxz.allo, try ctxz.allo.dupe(u8, stmz.colzText(0))); return list.items; }
fn have(list: []const []const u8, name: []const u8) bool { for (list) |item| if (std.mem.eql(u8, item, name)) return true; return false; }
fn filt(ctxz: cfgz.Ctxz, dbzz: *sqli.Dbzz, alia: []const u8, tabl: []const u8, tabs: []const []const u8, span: Span) ![]const u8 {
const cols = try colm(ctxz, dbzz, try fmtz(ctxz, "SELECT name FROM pragma_table_xinfo('{s}','{s}');", .{ tabl, alia })); const eqlz = std.mem.eql;
if (have(cols, "seen") and have(cols, "tsms")) return fmtz(ctxz, " WHERE seen<{d}", .{span.endz});
if (have(cols, "peri")) return fmtz(ctxz, " WHERE CAST(substr(peri,1,4) AS INTEGER)<={d}", .{span.year});
if (have(cols, "tsms")) return fmtz(ctxz, " WHERE tsms<{d}", .{span.endz});
if (eqlz(u8, tabl, "line") and have(cols, "repo") and have(tabs, "repo")) return fmtz(ctxz, " WHERE repo IN (SELECT numb FROM {s}.repo WHERE CAST(substr(peri,1,4) AS INTEGER)<={d})", .{ alia, span.year });
if ((eqlz(u8, tabl, "fing") or eqlz(u8, tabl, "done")) and have(cols, "iden") and have(tabs, "hist")) return fmtz(ctxz, " WHERE iden IN (SELECT iden FROM {s}.hist WHERE seen<{d})", .{ alia, span.endz });
return ""; }
fn cell(writ: *std.Io.Writer, text: []const u8) !void { if (std.mem.indexOfAny(u8, text, ",\"\r\n") == null) return writ.writeAll(text); try writ.writeByte('"'); for (text) |byte| { if (byte == '"') try writ.writeByte('"'); try writ.writeByte(byte); } try writ.writeByte('"'); }
fn csvz(ctxz: cfgz.Ctxz, dbzz: *sqli.Dbzz, tabl: []const u8, path: []const u8) !void {
var file = try std.Io.Dir.cwd().createFile(ctxz.iozz, path, .{}); defer file.close(ctxz.iozz); var buff: [65536]u8 = undefined; var writ = file.writer(ctxz.iozz, &buff); const outp = &writ.interface;
var stmz = try dbzz.prep(try fmtz(ctxz, "SELECT * FROM main.\"{s}\" ORDER BY rowid;", .{tabl})); defer stmz.fini(); const coun: usize = @intCast(stmz.cols());
for (0..coun) |inde| { if (inde > 0) try outp.writeByte(','); try cell(outp, stmz.name(@intCast(inde))); } try outp.writeAll("\r\n");
while (try stmz.step()) { for (0..coun) |inde| { const posz: c_int = @intCast(inde); if (inde > 0) try outp.writeByte(','); switch (stmz.kind(posz)) { .nulz => {}, .blob => for (stmz.colzBlob(posz)) |byte| try outp.print("{x:0>2}", .{byte}), .text => try cell(outp, stmz.colzText(posz)) } } try outp.writeAll("\r\n"); } try outp.flush(); }
pub fn copy(ctxz: cfgz.Ctxz, dbpz: [:0]const u8, csvd: []const u8, year: u32) !Expo {
const days = try dayz(ctxz, year + 1); const span: Span = .{ .year = year, .endz = (days - @as(i64, ctxz.conf.time_zone_hour) * 3600) * 1000 };
var dbzz = try sqli.Dbzz.make(dbpz); defer dbzz.clos(); var miss: std.ArrayList([]const u8) = .empty; var live: std.ArrayList(Appz) = .empty;
for (APPS) |appz| { const path = try cfgz.join(ctxz, &.{ ctxz.datz, appz.name, "data.db" }); if (!cfgz.here(ctxz, path)) { try miss.append(ctxz.allo, appz.name); continue; } var stmz = try dbzz.prep(try fmtz(ctxz, "ATTACH ?1 AS {s};", .{appz.pref})); defer stmz.fini(); try stmz.bindText(1, try uriz(ctxz, path)); _ = try stmz.step(); try live.append(ctxz.allo, appz); }
if (live.items.len == 0) return .{ .rows = &.{}, .miss = miss.items };
var rows: std.ArrayList(Rowz) = .empty; try dbzz.exec("BEGIN;");
for (live.items) |appz| { const tabs = try colm(ctxz, &dbzz, try fmtz(ctxz, "SELECT name FROM {s}.sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name;", .{appz.pref})); for (tabs) |tabl| { for (tabl) |byte| if (!std.ascii.isAlphanumeric(byte) and byte != '_') return error.TablName; const cond = try filt(ctxz, &dbzz, appz.pref, tabl, tabs, span); const name = try std.fmt.allocPrint(ctxz.allo, "{s}_{s}", .{ appz.pref, tabl }); try dbzz.exec(try fmtz(ctxz, "CREATE TABLE main.\"{s}\" AS SELECT * FROM {s}.\"{s}\"{s};", .{ name, appz.pref, tabl, cond })); const sour = try dbzz.scal(try fmtz(ctxz, "SELECT COUNT(*) FROM {s}.\"{s}\"{s};", .{ appz.pref, tabl, cond })); const dest = try dbzz.scal(try fmtz(ctxz, "SELECT COUNT(*) FROM main.\"{s}\";", .{name})); if (sour != dest) return error.RowzDiff; try rows.append(ctxz.allo, .{ .tabl = name, .numb = dest }); } }
try dbzz.exec("COMMIT;");
for (rows.items) |item| try csvz(ctxz, &dbzz, item.tabl, try std.fmt.allocPrint(ctxz.allo, "{s}/{s}.csv", .{ csvd, item.tabl }));
return .{ .rows = rows.items, .miss = miss.items }; }
pub fn dayz(ctxz: cfgz.Ctxz, year: u32) !i64 { var dbzz = try sqli.Dbzz.make(":memory:"); defer dbzz.clos(); return dbzz.scal(try fmtz(ctxz, "SELECT unixepoch('{d:0>4}-01-01');", .{year})); }
pub fn yearNowz(ctxz: cfgz.Ctxz) !u32 { var dbzz = try sqli.Dbzz.make(":memory:"); defer dbzz.clos(); const secs = std.Io.Clock.real.now(ctxz.iozz).toSeconds() + @as(i64, ctxz.conf.time_zone_hour) * 3600; return @intCast(try dbzz.scal(try fmtz(ctxz, "SELECT CAST(strftime('%Y',{d},'unixepoch') AS INTEGER);", .{secs}))); }
test "csv quotes only what needs it" { var buff: [64]u8 = undefined; var writ: std.Io.Writer = .fixed(&buff); try cell(&writ, "plain"); try cell(&writ, "a,\"b\"\n"); try std.testing.expectEqualStrings("plain\"a,\"\"b\"\"\n\"", writ.buffered()); }

const std = @import("std"); const cfgz = @import("cl-conf-load.zig"); const sqli = @import("sw-sqli-wrap.zig"); const logz = @import("ll-logz-line.zig"); const schm = @import("hs-hist-schm.zig"); const fold = @import("ff-file-fold.zig");
const CONS = .{ .titl = 200, .note = 500 };
pub const FLAG = [_][]const u8{ "kind", "titl", "note", "date_sign", "date_expi", "iden" };
pub const Wish = [FLAG.len]?[]const u8;
fn deny(what: []const u8) u8 { logz.logz("pape", .erro, what, "", ""); return 4; }
fn aply(dbzz: *sqli.Dbzz, rowz: *schm.Rowz, wish: Wish) !?[]const u8 {
inline for (FLAG[0..5], 0..) |name, inde| if (wish[inde]) |text| { @field(rowz, name) = std.mem.trim(u8, text, " \t"); };
const kind = for (schm.KIND) |item| { if (std.mem.eql(u8, item, rowz.kind)) break true; } else false; if (!kind) return "kind must be lice, deed, taxz, cont, iden, play or othr";
if (rowz.titl.len == 0 or rowz.titl.len > CONS.titl) return "titl needs 1 to 200 bytes"; if (rowz.note.len > CONS.note) return "note is too long (500 max)";
for ([_][]const u8{ rowz.titl, rowz.note }) |text| if (std.mem.indexOfAny(u8, text, "\r\n\t") != null or !std.unicode.utf8ValidateSlice(text)) return "titl and note must be one line of UTF-8 text";
for ([_][]const u8{ rowz.date_sign, rowz.date_expi }) |text| if (text.len > 0 and !try schm.dateGood(dbzz, text)) return "date must be YYYY-MM-DD"; return null; }
fn pick(ctxz: cfgz.Ctxz, arg: []const u8) !?[]const u8 { const path = if (std.mem.indexOfAny(u8, arg, "/\\") == null) try std.fs.path.join(ctxz.allo, &.{ ctxz.inbo, arg }) else arg; const info = std.Io.Dir.cwd().statFile(ctxz.iozz, path, .{ .follow_symlinks = false }) catch return null; if (info.kind != .file) return null; const dirp = try std.Io.Dir.cwd().realPathFileAlloc(ctxz.iozz, std.fs.path.dirname(path) orelse ".", ctxz.allo); const inbo = try std.Io.Dir.cwd().realPathFileAlloc(ctxz.iozz, ctxz.inbo, ctxz.allo); return if (std.mem.eql(u8, dirp, inbo)) path else null; }
fn nextIden(ctxz: cfgz.Ctxz, dbzz: *sqli.Dbzz, year: []const u8) ![]const u8 { var stmz = try dbzz.prep("SELECT ifnull(MAX(CAST(substr(iden,7) AS INTEGER)),0)+1 FROM hist WHERE substr(iden,1,6)='p'||?1||'-';"); defer stmz.fini(); try stmz.bindText(1, year); if (!try stmz.step()) return error.SqliStep; return std.fmt.allocPrint(ctxz.allo, "p{s}-{d:0>3}", .{ year, @as(u64, @intCast(stmz.colzIntz(0))) }); }
pub fn addz(ctxz: cfgz.Ctxz, arg: []const u8, wish: Wish) !u8 {
try fold.make(ctxz); const from = try pick(ctxz, arg) orelse return deny("file not found in inbo (only plain files there can be filed)");
try std.Io.Dir.cwd().createDirPath(ctxz.iozz, ctxz.data); var dbzz = try sqli.Dbzz.open(ctxz.dbpz); defer dbzz.clos(); try dbzz.exec(schm.SQLS); try dbzz.exec("BEGIN IMMEDIATE;"); var done = false; defer if (!done) dbzz.exec("ROLLBACK;") catch {};
var size: u64 = 0; const hash = try fold.hash(ctxz, from, &size); const list = try schm.filz(ctxz, &dbzz); for (list) |item| if (std.mem.eql(u8, item.hash, hash)) { logz.logz("pape", .erro, "already recorded, file left in inbo", item.iden, ""); return 4; };
const base = std.fs.path.basename(from); var rowz: schm.Rowz = .{ .titl = std.fs.path.stem(base) };
if (wish[5]) |iden| { rowz = for (try schm.pape(ctxz, list)) |item| { if (std.mem.eql(u8, item.iden, iden)) break item; } else return deny("no paper with that ID"); rowz.date_sign = ""; } else if (wish[0] == null) return deny("a new paper needs --kind");
if (try aply(&dbzz, &rowz, wish)) |what| return deny(what);
const nowd = try schm.dayz(ctxz, 0); const date = if (rowz.date_sign.len > 0) rowz.date_sign else nowd; if (wish[5] == null) rowz.iden = try nextIden(ctxz, &dbzz, nowd[0..4]);
rowz.path = try std.fmt.allocPrint(ctxz.allo, "{s}/{s}/{s}/{s}{s}{s}-{s}-{s}{s}", .{ ctxz.relz, date[0..4], rowz.kind, date[2..4], date[5..7], date[8..10], try fold.slug(ctxz.allo, rowz.titl), hash[0..8], try fold.extn(ctxz.allo, base) }); rowz.hash = hash; rowz.size = @intCast(size); rowz.stat = "here";
const dest = try cfgz.full(ctxz, rowz.path); try std.Io.Dir.cwd().createDirPath(ctxz.iozz, std.fs.path.dirname(dest).?); try schm.putz(ctxz, &dbzz, rowz);
std.Io.Dir.cwd().renamePreserve(from, std.Io.Dir.cwd(), dest, ctxz.iozz) catch |errz| return if (errz == error.PathAlreadyExists) deny("a file already sits at the filed path; nothing moved") else errz;
dbzz.exec("COMMIT;") catch |errz| { std.Io.Dir.cwd().renamePreserve(dest, std.Io.Dir.cwd(), from, ctxz.iozz) catch logz.logz("pape", .erro, "file moved but not recorded", dest, "move it back to inbo"); return errz; }; done = true;
cfgz.sayz(ctxz, "ok: filed {s} {s}{s}", .{ rowz.iden, rowz.path, if (size > ctxz.conf.file_byte_maxz) " (too big to cloud sync)" else "" }); return 0; }
pub fn edit(ctxz: cfgz.Ctxz, iden: []const u8, wish: Wish) !u8 {
if (!cfgz.here(ctxz, ctxz.dbpz)) return deny("no paper with that ID"); var dbzz = try sqli.Dbzz.open(ctxz.dbpz); defer dbzz.clos(); try dbzz.exec(schm.SQLS); try dbzz.exec("BEGIN IMMEDIATE;"); var done = false; defer if (!done) dbzz.exec("ROLLBACK;") catch {};
var rowz = for (try schm.pape(ctxz, try schm.filz(ctxz, &dbzz))) |item| { if (std.mem.eql(u8, item.iden, iden)) break item; } else return deny("no paper with that ID");
if (try aply(&dbzz, &rowz, wish)) |what| return deny(what); try schm.putz(ctxz, &dbzz, rowz); try dbzz.exec("COMMIT;"); done = true; cfgz.sayz(ctxz, "ok: edit {s}", .{iden}); return 0; }

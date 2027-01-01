const std = @import("std"); const cfgz = @import("cl-conf-load.zig"); const sqli = @import("sw-sqli-wrap.zig"); const sumz = @import("sf-sums-file.zig"); const expo = @import("ec-expo-copy.zig");
const CONS = .{ .pape = "busi_pape", .extz = 8, .hexz = 16, .bads = [_][]const u8{ "bak", "dll", "exe", "gguf", "lock", "log", "part", "so", "wasm", "join" } };
pub const Filz = struct { stor: []const u8, orig: []const u8, hash: []const u8, size: u64, part: bool };
pub const Pape = struct { list: []const Filz, lost: []const []const u8 };
const Sink = struct { ctxz: cfgz.Ctxz, stag: []const u8, year: u32, sums: *std.ArrayList(sumz.Sumz), list: std.ArrayList(Filz) = .empty, lost: std.ArrayList([]const u8) = .empty };
fn stor(ctxz: cfgz.Ctxz, pref: []const u8, orig: []const u8, hash: []const u8) ![]const u8 { var extz = std.fs.path.extension(orig); var good = extz.len > 1 and extz.len <= CONS.extz + 1; if (good) for (extz[1..]) |byte| { good = good and std.ascii.isAlphanumeric(byte); }; if (good) for (CONS.bads) |item| { good = good and !std.ascii.eqlIgnoreCase(item, extz[1..]); }; extz = if (good) try std.ascii.allocLowerString(ctxz.allo, extz) else ".data"; return std.fmt.allocPrint(ctxz.allo, "pape/{s}/{s}{s}", .{ pref, hash[0..CONS.hexz], extz }); }
fn prev(ctxz: cfgz.Ctxz, year: u32, name: []const u8) ![]const []const u8 { var dirz = std.Io.Dir.cwd().openDir(ctxz.iozz, ctxz.docs, .{ .iterate = true }) catch return &.{}; defer dirz.close(ctxz.iozz); const head = try std.fmt.allocPrint(ctxz.allo, "{d}-v", .{year}); var iter = dirz.iterate(); while (try iter.next(ctxz.iozz)) |entr| { if (entr.kind != .directory or !std.mem.startsWith(u8, entr.name, head)) continue; const list = try sumz.bits(ctxz, try cfgz.join(ctxz, &.{ ctxz.docs, entr.name, name })); if (list.len > 0) return list; } return &.{}; }
fn take(sink: *Sink, pref: []const u8, orig: []const u8, want: []const u8) !void {
const ctxz = sink.ctxz; const path = try std.fs.path.resolve(ctxz.allo, &.{ ctxz.root, orig }); var srcs: []const []const u8 = &.{}; var hash = want;
if (sumz.hash(ctxz, path)) |seen| { if (want.len == 0 or std.mem.eql(u8, seen, want)) { srcs = try ctxz.allo.dupe([]const u8, &.{path}); hash = seen; } } else |errz| if (errz != error.FileNotFound) return errz;
if (srcs.len == 0 and want.len > 0) srcs = try prev(ctxz, sink.year, try stor(ctxz, pref, orig, want));
if (srcs.len == 0) return sink.lost.append(ctxz.allo, orig);
const name = try stor(ctxz, pref, orig, hash); for (sink.list.items) |item| if (std.mem.eql(u8, item.stor, name)) return sink.list.append(ctxz.allo, .{ .stor = name, .orig = try ctxz.allo.dupe(u8, orig), .hash = item.hash, .size = item.size, .part = false });
const done = try sumz.putz(ctxz, srcs, sink.stag, name, sink.sums); if (!std.mem.eql(u8, done.hash, hash)) return error.PapeMove;
try sink.list.append(ctxz.allo, .{ .stor = name, .orig = try ctxz.allo.dupe(u8, orig), .hash = done.hash, .size = done.size, .part = done.part }); }
fn hist(sink: *Sink, year: u32) !void {
const ctxz = sink.ctxz; const ydbz = try std.fs.path.joinZ(ctxz.allo, &.{ sink.stag, try std.fmt.allocPrint(ctxz.allo, "{d}.db", .{year}) });
var dbzz = try sqli.Dbzz.read(ydbz); defer dbzz.clos(); if (try dbzz.scal("SELECT COUNT(*) FROM sqlite_master WHERE name='busi_pape_hist';") == 0) return;
const from = (try expo.dayz(ctxz, year) - @as(i64, ctxz.conf.time_zone_hour) * 3600) * 1000;
var stmz = try dbzz.prep("SELECT h.hash,h.path FROM (SELECT MIN(numb) frst FROM busi_pape_hist GROUP BY hash) g JOIN busi_pape_hist h ON h.numb=g.frst WHERE h.tsms>=?1 ORDER BY h.numb;"); defer stmz.fini(); try stmz.bindIntz(1, from);
while (try stmz.step()) { const hash = try ctxz.allo.dupe(u8, stmz.colzText(0)); const path = try ctxz.allo.dupe(u8, stmz.colzText(1)); if (hash.len != 64) return error.PapeHash; try take(sink, CONS.pape, path, hash); } }
fn less(_: void, left: []const u8, rite: []const u8) bool { return std.mem.lessThan(u8, left, rite); }
fn pruf(sink: *Sink, appz: expo.Appz, year: u32) !void {
const ctxz = sink.ctxz; const yarz = try std.fmt.allocPrint(ctxz.allo, "{d}", .{year}); var dirz = std.Io.Dir.cwd().openDir(ctxz.iozz, try cfgz.join(ctxz, &.{ ctxz.docz, appz.name, yarz }), .{ .iterate = true }) catch |errz| return if (errz == error.FileNotFound) {} else errz; defer dirz.close(ctxz.iozz);
var walk = try dirz.walk(ctxz.allo); defer walk.deinit(); var list: std.ArrayList([]const u8) = .empty; while (try walk.next(ctxz.iozz)) |entr| { if (entr.kind == .file) try list.append(ctxz.allo, try ctxz.allo.dupe(u8, entr.path)); } std.mem.sort([]const u8, list.items, {}, less);
for (list.items) |name| try take(sink, appz.pref, try std.fmt.allocPrint(ctxz.allo, ".z000-docs/{s}/{s}/{s}/{s}", .{ cfgz.CONS.base, appz.name, yarz, name }), ""); }
pub fn copy(ctxz: cfgz.Ctxz, stag: []const u8, year: u32, sums: *std.ArrayList(sumz.Sumz)) !Pape {
var sink: Sink = .{ .ctxz = ctxz, .stag = stag, .year = year, .sums = sums }; try hist(&sink, year);
for (expo.APPS) |appz| if (!std.mem.eql(u8, appz.pref, CONS.pape)) try pruf(&sink, appz, year);
return .{ .list = sink.list.items, .lost = sink.lost.items }; }
test "stored names never match a sync skip pattern" { var aren: std.heap.ArenaAllocator = .init(std.testing.allocator); defer aren.deinit(); var ctxz: cfgz.Ctxz = undefined; ctxz.allo = aren.allocator(); const hash = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"; for ([_][2][]const u8{ .{ "a/b.PDF", ".pdf" }, .{ "a/b.bak", ".data" }, .{ "a/b.LOG", ".data" }, .{ "a/b.bak_1", ".data" }, .{ "a/b", ".data" } }) |item| try std.testing.expectEqualStrings(item[1], std.fs.path.extension(try stor(ctxz, "x", item[0], hash))); }

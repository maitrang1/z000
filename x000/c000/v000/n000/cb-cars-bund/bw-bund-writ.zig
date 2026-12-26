const std = @import("std"); const sqli = @import("sw-sqli-wrap.zig"); const tyco = @import("tc-type-core.zig"); const evid = @import("es-evid-scor.zig");
const Capt = struct { keyz: u64, tsms: i64, bund: u32 };
fn lessCapt(_: void, left: Capt, rigt: Capt) bool { return left.tsms < rigt.tsms; }
fn placText(plac: tyco.Plac) []const u8 { return switch (plac) { .open => "open", .bund => "bund", .evnt => "evnt", .orph => "orph" }; }
fn roleText(role: tyco.Role) []const u8 { return switch (role) { .none => "none", .capt => "capt", .foll => "foll", .medi => "medi" }; }
fn makeIdns(allo: std.mem.Allocator, lins: []const tyco.Line, bnds: []const tyco.Bund) ![]const []const u8 { const idns = try allo.alloc([]const u8, bnds.len); var seen = std.StringHashMap(void).init(allo); for (bnds, idns) |bund, *iden| { const line = lins[bund.frst]; iden.* = if (seen.contains(line.iden)) try std.fmt.allocPrint(allo, "{s}~{s}", .{ line.iden, line.grou }) else line.iden; try seen.put(iden.*, {}); } return idns; }
pub fn writAllz(allo: std.mem.Allocator, dbzz: *sqli.Dbzz, lins: []const tyco.Line, slot: []const tyco.Slot, bnds: []const tyco.Bund) !void {
const idns = try makeIdns(allo, lins, bnds);
try dbzz.exec("BEGIN IMMEDIATE;"); errdefer dbzz.exec("ROLLBACK;") catch {};
try dbzz.exec("DELETE FROM evid; DELETE FROM memb; DELETE FROM bund;");
{ var stmz = try dbzz.prep("INSERT INTO bund(iden,grou,frmz,howz,conf,warn,phot,capt,bran,mode,tsms) VALUES(?1,?2,?3,'rule',?4,?5,?6,?7,?8,?9,?10);"); defer stmz.fini();
for (bnds, idns) |bund, iden| { const line = lins[bund.frst]; stmz.rese(); try stmz.bindText(1, iden); try stmz.bindText(2, line.grou); try stmz.bindText(3, line.frmz); try stmz.bindIntz(4, bund.conf); try stmz.bindIntz(5, bund.warn); try stmz.bindIntz(6, bund.phot); try stmz.bindIntz(7, bund.capt); try stmz.bindText(8, bund.bran); try stmz.bindText(9, bund.mode); try stmz.bindIntz(10, line.tsms); _ = try stmz.step(); } }
{ var stmz = try dbzz.prep("INSERT INTO memb(grou,mess,bund,plac,role,whyz,tsms) VALUES(?1,?2,?3,?4,?5,?6,?7);"); defer stmz.fini();
for (lins, 0..) |line, indx| { const plcz = slot[indx]; stmz.rese(); try stmz.bindText(1, line.grou); try stmz.bindText(2, line.iden); try stmz.bindText(3, if (plcz.plac == .bund) idns[plcz.bund] else ""); try stmz.bindText(4, placText(plcz.plac)); try stmz.bindText(5, roleText(plcz.role)); try stmz.bindText(6, plcz.whyz); try stmz.bindIntz(7, line.tsms); _ = try stmz.step(); } }
{ var stmz = try dbzz.prep("INSERT OR IGNORE INTO evid(bund,kind,valu,conf) VALUES(?1,?2,?3,?4);"); defer stmz.fini();
for (lins, 0..) |line, indx| { const plcz = slot[indx]; if (plcz.plac != .bund or line.dupe.len == 0) continue; stmz.rese(); try stmz.bindText(1, idns[plcz.bund]); try stmz.bindText(2, "dupe"); try stmz.bindText(3, line.dupe); try stmz.bindIntz(4, 100); _ = try stmz.step(); }
var caps: std.ArrayList(Capt) = .empty; for (bnds, 0..) |bund, bunx| { if (bund.capz < 0) continue; const capt = lins[@intCast(bund.capz)]; try caps.append(allo, .{ .keyz = evid.hashCaps(capt.text) ^ evid.hashSend(capt.frmz), .tsms = capt.tsms, .bund = @intCast(bunx) }); }
std.mem.sort(Capt, caps.items, {}, lessCapt); var seen = std.AutoHashMap(u64, u32).init(allo);
for (caps.items) |capt| { if (seen.get(capt.keyz)) |frst| { if (frst != capt.bund) { stmz.rese(); try stmz.bindText(1, idns[capt.bund]); try stmz.bindText(2, "repo"); try stmz.bindText(3, idns[frst]); try stmz.bindIntz(4, 100); _ = try stmz.step(); } } else try seen.put(capt.keyz, capt.bund); } }
try dbzz.exec("COMMIT;"); }

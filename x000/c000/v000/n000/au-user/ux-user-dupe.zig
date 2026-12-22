const std = @import("std");
const logz = @import("ll-logz-line.zig");
const cfgz = @import("cl-conf-load.zig");
const ixdt = @import("id-indx-data.zig");
const shar = @import("sa-shar-allo.zig");
const udat = @import("ud-user-data.zig");
const tcas = @import("tc-titl-case.zig");
pub const Cnew = struct { kind: []const u8, valu: []const u8, norm: []const u8, shap: bool };
fn hold(ctxz: cfgz.Ctxz, whyz: []const u8) !void {
if (ctxz.args.forc) { logz.logz("anew", .warn, "forced past a duplicate", whyz, "check: au-user getz <abbr>"); return; }
logz.logz("anew", .erro, "user exists", whyz, "check: au-user getz <abbr>; or add --forc if truly new");
return error.UserDupe;
}
pub fn dupeChek(ctxz: cfgz.Ctxz, ixdb: *ixdt.Indx, conz: []const Cnew, name: []const u8, born: []const u8) !void {
const allo = ctxz.allo;
for (conz, 0..) |cnew, indx| {
if (!cnew.shap) logz.logz("anew", .warn, "contact shape looks wrong", cnew.kind, "check it; it is stored unverified");
for (conz[0..indx]) |prev| if (std.mem.eql(u8, prev.kind, cnew.kind) and std.mem.eql(u8, prev.norm, cnew.norm)) { logz.logz("anew", .erro, "contact given twice", cnew.kind, "give each contact once"); return error.UserDupe; };
const iden = (try ixdb.contDupe(allo, cnew.kind, cnew.norm)) orelse continue;
const abbr = if (try ixdb.lookKeyz(allo, "iden", iden)) |hitz| hitz.abbr else iden;
if (std.mem.eql(u8, cnew.kind, "othe")) { logz.logz("anew", .warn, "maybe the same user", abbr, "check: au-user getz <abbr>"); continue; }
try hold(ctxz, try std.fmt.allocPrint(allo, "same {s} as {s}", .{ cnew.kind, abbr }));
}
if (born.len == 0) return;
var stmt = try ixdb.dbzz.prep("SELECT user_iden,shar_path FROM iden WHERE name_fold=?1;");
defer stmt.fini();
try stmt.bindText(1, try tcas.foldAscz(allo, name));
var hits: std.ArrayList([2][]const u8) = .empty;
while (try stmt.step()) try hits.append(allo, .{ try allo.dupe(u8, stmt.colzText(0)), try allo.dupe(u8, stmt.colzText(1)) });
for (hits.items) |hitz| {
if (!shar.fileHave(ctxz, hitz[1])) continue;
var dbzz = try udat.shrdOpen(ctxz, hitz[1]);
defer dbzz.shut();
const urow = (try udat.userGetz(&dbzz, allo, hitz[0])) orelse continue;
if (std.mem.eql(u8, urow.born, born)) logz.logz("anew", .warn, "same name and birthday", urow.abbr, "check: au-user getz <abbr>");
}
}

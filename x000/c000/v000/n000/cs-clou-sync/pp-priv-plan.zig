const std = @import("std");
pub const Item = struct { path: []const u8, shaz: []const u8, mtim: i64, gone: bool = false };
pub const Mode = enum { sync, pull, push };
pub const Kind = enum { same, farz, near, drop, asid, mine, them, keep, forg };
pub const Actz = struct { kind: Kind, path: []const u8 };
pub fn kindPick(mode: Mode, near: ?Item, farz: ?Item, base: ?[]const u8, tiez: i64) ?Kind {
const samz = std.mem.eql;
const nitm = near orelse { const fitm = farz orelse return if (base != null) .forg else null; if (fitm.gone) return if (base != null) .forg else null; if (mode == .pull or base == null) return if (mode == .push) null else .near; return .drop; };
const fitm = farz orelse return if (mode == .pull) null else .farz;
if (fitm.gone) { if (mode == .push) return if (samz(u8, nitm.shaz, fitm.shaz)) .keep else .farz; if (base != null or samz(u8, nitm.shaz, fitm.shaz)) return .asid; return if (mode == .pull) null else .farz; }
if (samz(u8, nitm.shaz, fitm.shaz)) return .same;
const nold = base != null and samz(u8, nitm.shaz, base.?);
const fold = base != null and samz(u8, fitm.shaz, base.?);
if (nold) return if (mode == .push) null else .near;
if (fold) return if (mode == .pull) null else .farz;
return switch (mode) { .pull => .them, .push => .mine, .sync => if (nitm.mtim > fitm.mtim + tiez) .mine else .them };
}
pub fn farzWrit(kind: Kind) bool { return kind == .farz or kind == .mine or kind == .drop; }
pub fn nearWrit(kind: Kind) bool { return kind == .near or kind == .them or kind == .asid; }
pub fn brak(delz: usize, totl: usize, here: usize, maxz: usize, pcnt: usize) bool { return delz > maxz or (delz > 5 and delz * 100 > pcnt * totl) or (here == 0 and delz > 0); }

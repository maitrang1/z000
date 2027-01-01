const std = @import("std"); const core = @import("cb-core-base.zig"); const logz = @import("ll-logz-line.zig");
pub const Line = struct { dire: []const u8 = "", name: []const u8 = "", text: []const u8 = "", tsms: i64 = 0, urlz: []const u8 = "" };
pub const Item = struct { iden: i64, plat: []const u8, kind: []const u8, name: []const u8 = "", chat: []const u8 = "", subj: []const u8 = "", text: []const u8 = "", tsms: i64 = 0, usid: []const u8 = "", urlz: []const u8 = "", thrd: []const Line = &.{} };
pub const Mine = struct { plat: []const u8, text: []const u8 };
pub const Feed = struct { okay: bool, wait: []const Item = &.{}, mine: []const Mine = &.{} };
pub fn pars(allo: std.mem.Allocator, byte: []const u8) !Feed { const outp = core.jsnp(Feed, allo, byte) catch return error.FeedFail; if (!outp.okay) return error.FeedFail; return outp; }
pub fn feed(ctxz: core.Ctxz) !Feed { const outc = try core.call(ctxz, &.{ try core.exez(ctxz, "uu-user-upda"), "wait", "--json" }, 60); if (outc.code != 0) { logz.logz("feed", .erro, "uu-user-upda failed", std.mem.trim(u8, outc.fail, " \r\n"), "run uu-user-upda wait --json"); return error.FeedFail; } return pars(ctxz.allo, outc.text); }
pub fn open(thrd: []const Line) []const Line { var star = thrd.len; while (star > 0 and !std.mem.eql(u8, thrd[star - 1].dire, "mami_resp")) star -= 1; return thrd[star..]; }
test "open keeps only lines after my last one" { try std.testing.expectEqual(@as(usize, 1), open(&.{ .{ .dire = "them_resp" }, .{ .dire = "mami_resp" }, .{ .dire = "them_resp" } }).len); }

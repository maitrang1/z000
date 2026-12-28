const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cs-chat-sign";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "acct", "" } };
pub const need: []const []const u8 = &.{ "acct" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "user text", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "signal-cli", "-a", "{acct}", "send", "-m", "{2}", "{1}" }, .need = &.{ "acct" }, .anon = true }, .{ .name = "recv", .argn = 0, .helpz = "", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "signal-cli", "-a", "{acct}", "receive" }, .need = &.{ "acct" }, .anon = true } };

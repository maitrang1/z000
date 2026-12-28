const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sa-sqll-azur";
pub const host = "";
pub const auth = "envz|SQLCMDPASSWORD";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "srvr", "" }, .{ "dbnm", "" }, .{ "suid", "" } };
pub const need: []const []const u8 = &.{ "srvr", "dbnm", "suid" };
pub const cmds = [_]Cmdz{ .{ .name = "qury", .argn = 1, .helpz = "sqlz", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "sqlcmd", "-S", "{srvr}", "-d", "{dbnm}", "-U", "{suid}", "-N", "-b", "-Q", "{1}" }, .need = &.{ "srvr", "dbnm", "suid" }, .anon = false } };

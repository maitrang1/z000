const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ka-keys-aivn";
pub const host = "";
pub const auth = "envz|REDISCLI_AUTH";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "srvr", "" }, .{ "port", "" } };
pub const need: []const []const u8 = &.{ "srvr", "port" };
pub const cmds = [_]Cmdz{ .{ .name = "getz", .argn = 1, .helpz = "keyz", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "valkey-cli", "--tls", "-h", "{srvr}", "-p", "{port}", "--user", "default", "GET", "{1}" }, .need = &.{ "srvr", "port" }, .anon = false }, .{ .name = "setz", .argn = 2, .helpz = "keyz valu", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "valkey-cli", "--tls", "-h", "{srvr}", "-p", "{port}", "--user", "default", "SET", "{1}", "{2}" }, .need = &.{ "srvr", "port" }, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sl-serv-lncl";
pub const host = "";
pub const auth = "head|x-lc-key";
pub const heds: []const [2][]const u8 = &.{ .{ "x-lc-id", "{appz}" } };
pub const vars: []const [2][]const u8 = &.{ .{ "appz", "" } };
pub const need: []const []const u8 = &.{ "appz" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "clss", .meth = "GET", .path = "/1.1/classes/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "appz" }, .anon = false }, .{ .name = "call", .argn = 2, .helpz = "func body", .meth = "POST", .path = "/1.1/functions/{1}", .body = "{+2}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "appz" }, .anon = false } };

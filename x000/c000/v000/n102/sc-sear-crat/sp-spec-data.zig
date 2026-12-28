const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sc-sear-crat";
pub const host = "crates.io";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{ .{ "user-agent", "z000-app/1.0 ({cont})" } };
pub const vars: []const [2][]const u8 = &.{ .{ "cont", "" } };
pub const need: []const []const u8 = &.{ "cont" };
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "qury", .meth = "GET", .path = "/api/v1/crates?q={1}&per_page=10", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cont" }, .anon = false } };

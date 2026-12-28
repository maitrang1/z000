const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "to-trac-oobs";
pub const host = "http://localhost:5080";
pub const auth = "basc";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "orgz", "default" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/{orgz}/streams?type=traces", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "qury", .argn = 3, .helpz = "sqlz strt endz", .meth = "POST", .path = "/api/{orgz}/_search?type=traces", .body = "{\"query\":{\"sql\":\"{1}\",\"start_time\":{+2},\"end_time\":{+3},\"size\":20}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

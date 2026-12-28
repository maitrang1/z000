const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rw-real-webp";
pub const host = "";
pub const auth = "jwts";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "hubz text", .meth = "POST", .path = "/api/hubs/{1}/:send?api-version=2023-07-01", .body = "{2}", .ctyp = "text/plain", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

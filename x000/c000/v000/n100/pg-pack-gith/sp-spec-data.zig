const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "pg-pack-gith";
pub const host = "api.github.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{ .{ "accept", "application/vnd.github+json" } };
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "type", .meth = "GET", .path = "/user/packages?package_type={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "vers", .argn = 2, .helpz = "type name", .meth = "GET", .path = "/user/packages/{1}/{2}/versions", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

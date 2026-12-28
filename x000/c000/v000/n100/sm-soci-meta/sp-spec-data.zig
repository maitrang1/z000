const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sm-soci-meta";
pub const host = "graph.facebook.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "page", "" } };
pub const need: []const []const u8 = &.{ "page" };
pub const cmds = [_]Cmdz{ .{ .name = "post", .argn = 1, .helpz = "text", .meth = "POST", .path = "/v23.0/{page}/feed", .body = "message={1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{ "page" }, .anon = false } };

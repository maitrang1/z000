const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sg-subd-gith";
pub const host = "api.github.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{ .{ "accept", "application/vnd.github+json" } };
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "show", .argn = 2, .helpz = "ownr repo", .meth = "GET", .path = "/repos/{1}/{2}/pages", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "enab", .argn = 3, .helpz = "ownr repo brch", .meth = "POST", .path = "/repos/{1}/{2}/pages", .body = "{\"source\":{\"branch\":\"{3}\",\"path\":\"/\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

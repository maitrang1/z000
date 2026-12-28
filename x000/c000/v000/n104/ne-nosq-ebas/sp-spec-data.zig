const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ne-nosq-ebas";
pub const host = "api.8base.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "wksp", "" } };
pub const need: []const []const u8 = &.{ "wksp" };
pub const cmds = [_]Cmdz{ .{ .name = "qury", .argn = 1, .helpz = "gqlz", .meth = "POST", .path = "/{wksp}", .body = "{\"query\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "wksp" }, .anon = false } };

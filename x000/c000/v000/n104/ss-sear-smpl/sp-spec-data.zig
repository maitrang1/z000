const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ss-sear-smpl";
pub const host = "api.simplescraper.io";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "page", .argn = 1, .helpz = "urlz", .meth = "POST", .path = "/v1/extract", .body = "{\"url\":\"{1}\",\"markdown\":true}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

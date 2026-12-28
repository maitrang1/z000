const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mp-malw-phsh";
pub const host = "checkurl.phishtank.com";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{ .{ "user-agent", "phishtank/z000-app" } };
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "chek", .argn = 1, .helpz = "urlz", .meth = "POST", .path = "/checkurl/", .body = "url={1}&format=json", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

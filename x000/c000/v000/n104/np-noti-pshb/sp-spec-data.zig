const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "np-noti-pshb";
pub const host = "api.pushbullet.com";
pub const auth = "head|access-token";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "push", .argn = 2, .helpz = "titl text", .meth = "POST", .path = "/v2/pushes", .body = "{\"type\":\"note\",\"title\":\"{1}\",\"body\":\"{2}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "mine", .argn = 0, .helpz = "", .meth = "GET", .path = "/v2/users/me", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

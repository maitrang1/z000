const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sv-soci-vkon";
pub const host = "api.vk.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "post", .argn = 2, .helpz = "ownr text", .meth = "POST", .path = "/method/wall.post", .body = "owner_id={1}&message={2}&v=5.199&access_token={keyv}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "mine", .argn = 0, .helpz = "", .meth = "POST", .path = "/method/users.get", .body = "v=5.199&access_token={keyv}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

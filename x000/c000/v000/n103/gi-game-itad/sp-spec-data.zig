const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "gi-game-itad";
pub const host = "api.isthereanydeal.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "name", .meth = "GET", .path = "/games/search/v1?key={keyv}&title={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "pric", .argn = 1, .helpz = "gaid", .meth = "POST", .path = "/games/prices/v3?key={keyv}", .body = "[\"{1}\"]", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

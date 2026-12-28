const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ls-loca-simp";
pub const host = "api.simplelocalize.io";
pub const auth = "head|x-simplelocalize-token";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "lang", .meth = "GET", .path = "/api/v2/translations?language={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "setz", .argn = 3, .helpz = "keyz lang text", .meth = "PATCH", .path = "/api/v2/translations", .body = "{\"key\":\"{1}\",\"language\":\"{2}\",\"text\":\"{3}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

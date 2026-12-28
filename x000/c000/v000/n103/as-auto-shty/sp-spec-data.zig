const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "as-auto-shty";
pub const host = "api.sheety.co";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "rows", .argn = 3, .helpz = "user proj shet", .meth = "GET", .path = "/{1}/{2}/{3}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "addz", .argn = 4, .helpz = "user proj shet body", .meth = "POST", .path = "/{1}/{2}/{3}", .body = "{+4}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

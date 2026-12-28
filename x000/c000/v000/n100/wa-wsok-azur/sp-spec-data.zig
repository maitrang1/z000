const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "wa-wsok-azur";
pub const host = "";
pub const auth = "jwts";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 3, .helpz = "hubz targ text", .meth = "POST", .path = "/api/hubs/{1}/:send?api-version=2022-11-01", .body = "{\"target\":\"{2}\",\"arguments\":[\"{3}\"]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

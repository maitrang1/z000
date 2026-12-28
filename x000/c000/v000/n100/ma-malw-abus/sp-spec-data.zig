const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ma-malw-abus";
pub const host = "api.abuseipdb.com";
pub const auth = "head|key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "chek", .argn = 1, .helpz = "addr", .meth = "GET", .path = "/api/v2/check?ipAddress={1}&maxAgeInDays=90", .body = "", .ctyp = "", .heds = &.{ .{ "accept", "application/json" } }, .argv = &.{}, .need = &.{}, .anon = false } };

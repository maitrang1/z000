const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ma-mail-addy";
pub const host = "app.addy.io";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{ .{ "x-requested-with", "XMLHttpRequest" } };
pub const vars: []const [2][]const u8 = &.{ .{ "domn", "anonaddy.me" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/v1/aliases", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "make", .argn = 1, .helpz = "desc", .meth = "POST", .path = "/api/v1/aliases", .body = "{\"domain\":\"{domn}\",\"description\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

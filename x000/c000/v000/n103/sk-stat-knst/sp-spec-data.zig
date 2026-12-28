const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sk-stat-knst";
pub const host = "api.kinsta.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "cmpy", "" } };
pub const need: []const []const u8 = &.{ "cmpy" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/v2/static-sites?company={cmpy}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cmpy" }, .anon = false }, .{ .name = "getz", .argn = 1, .helpz = "iden", .meth = "GET", .path = "/v2/static-sites/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

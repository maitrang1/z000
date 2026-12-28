const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rg-remo-guac";
pub const host = "http://localhost:8080";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "logn", .argn = 0, .helpz = "", .meth = "POST", .path = "/guacamole/api/tokens", .body = "username={user}&password={pass}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "list", .argn = 2, .helpz = "tokn dsrc", .meth = "GET", .path = "/guacamole/api/session/data/{2}/connections?token={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mp-mock-post";
pub const host = "postman-echo.com";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "getz", .argn = 1, .helpz = "text", .meth = "GET", .path = "/get?text={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "post", .argn = 1, .helpz = "data", .meth = "POST", .path = "/post", .body = "{+1}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

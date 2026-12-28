const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sd-spre-dtst";
pub const host = "http://localhost:8001";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "tabl", .argn = 2, .helpz = "dbnm tabl", .meth = "GET", .path = "/{1}/{2}.json?_shape=array", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "squl", .argn = 2, .helpz = "dbnm qury", .meth = "GET", .path = "/{1}.json?sql={2}&_shape=array", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

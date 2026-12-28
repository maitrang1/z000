const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "dl-desi-lott";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "link", .argn = 1, .helpz = "qury", .meth = "SAYZ", .path = "https://lottiefiles.com/search?q={1}&category=animations", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = true }, .{ .name = "getz", .argn = 1, .helpz = "path", .meth = "GET", .path = "https://assets-v2.lottiefiles.com/{+1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

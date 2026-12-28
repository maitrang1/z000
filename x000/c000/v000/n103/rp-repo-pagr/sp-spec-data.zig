const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rp-repo-pagr";
pub const host = "pagure.io";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "qury", .meth = "GET", .path = "/api/0/projects?pattern={1}&per_page=20", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "issu", .argn = 1, .helpz = "repo", .meth = "GET", .path = "/api/0/{+1}/issues", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

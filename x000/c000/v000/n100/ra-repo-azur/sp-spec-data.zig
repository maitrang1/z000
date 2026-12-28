const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ra-repo-azur";
pub const host = "dev.azure.com";
pub const auth = "pats";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "orgz", "" } };
pub const need: []const []const u8 = &.{ "orgz" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/{orgz}/_apis/git/repositories?api-version=7.1", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "orgz" }, .anon = false }, .{ .name = "proj", .argn = 0, .helpz = "", .meth = "GET", .path = "/{orgz}/_apis/projects?api-version=7.1", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "orgz" }, .anon = false } };

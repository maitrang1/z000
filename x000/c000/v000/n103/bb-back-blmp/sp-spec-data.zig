const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "bb-back-blmp";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "rmot", "blomp" }, .{ "cont", "" } };
pub const need: []const []const u8 = &.{ "cont" };
pub const cmds = [_]Cmdz{ .{ .name = "push", .argn = 1, .helpz = "path", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "rclone", "copy", "{1}", "{rmot}:{cont}" }, .need = &.{ "cont" }, .anon = true }, .{ .name = "list", .argn = 0, .helpz = "", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "rclone", "ls", "{rmot}:{cont}" }, .need = &.{ "cont" }, .anon = true } };

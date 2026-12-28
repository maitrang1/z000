const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "on-obje-ntfy";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "push", .argn = 3, .helpz = "stor keyz file", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "netlify", "blobs:set", "{1}", "{2}", "--input", "{3}" }, .need = &.{}, .anon = true }, .{ .name = "pull", .argn = 2, .helpz = "stor keyz", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "netlify", "blobs:get", "{1}", "{2}" }, .need = &.{}, .anon = true }, .{ .name = "list", .argn = 1, .helpz = "stor", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "netlify", "blobs:list", "{1}" }, .need = &.{}, .anon = true } };

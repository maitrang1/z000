const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "vl-voic-linp";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "call", .argn = 1, .helpz = "addr", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "linphonecsh", "dial", "{1}" }, .need = &.{}, .anon = true }, .{ .name = "hang", .argn = 0, .helpz = "", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "linphonecsh", "hangup" }, .need = &.{}, .anon = true }, .{ .name = "regs", .argn = 0, .helpz = "", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "linphonecsh", "status", "register" }, .need = &.{}, .anon = true } };

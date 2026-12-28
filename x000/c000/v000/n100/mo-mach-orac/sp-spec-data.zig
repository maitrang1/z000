const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mo-mach-orac";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "comp", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "oci", "compute", "instance", "list", "--compartment-id", "{1}" }, .need = &.{}, .anon = true }, .{ .name = "strt", .argn = 1, .helpz = "iden", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "oci", "compute", "instance", "action", "--action", "START", "--instance-id", "{1}" }, .need = &.{}, .anon = true }, .{ .name = "stop", .argn = 1, .helpz = "iden", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "oci", "compute", "instance", "action", "--action", "SOFTSTOP", "--instance-id", "{1}" }, .need = &.{}, .anon = true } };

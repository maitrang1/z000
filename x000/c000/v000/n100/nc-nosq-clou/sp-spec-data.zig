const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "nc-nosq-clou";
pub const host = "";
pub const auth = "ibmz";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "dbnm", .meth = "GET", .path = "/{1}/_all_docs?include_docs=true&limit=20", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "getz", .argn = 2, .helpz = "dbnm iden", .meth = "GET", .path = "/{1}/{2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "putz", .argn = 2, .helpz = "dbnm data", .meth = "POST", .path = "/{1}", .body = "{+2}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

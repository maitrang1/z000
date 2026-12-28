const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ar-auto-rsdb";
pub const host = "";
pub const auth = "head|x-apikey";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "coll", .meth = "GET", .path = "/rest/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "addz", .argn = 2, .helpz = "coll body", .meth = "POST", .path = "/rest/{1}", .body = "{+2}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "as-auto-stin";
pub const host = "api.steinhq.com";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "rows", .argn = 2, .helpz = "iden shet", .meth = "GET", .path = "/v1/storages/{1}/{2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "addz", .argn = 3, .helpz = "iden shet body", .meth = "POST", .path = "/v1/storages/{1}/{2}", .body = "[{+3}]", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

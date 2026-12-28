const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "il-imag-leon";
pub const host = "cloud.leonardo.ai";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "make", .argn = 1, .helpz = "prmt", .meth = "POST", .path = "/api/rest/v1/generations", .body = "{\"prompt\":\"{1}\",\"num_images\":1}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "rslt", .argn = 1, .helpz = "iden", .meth = "GET", .path = "/api/rest/v1/generations/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

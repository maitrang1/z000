const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "os-obje-sirv";
pub const host = "api.sirv.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "path", .meth = "GET", .path = "/v2/files/readdir?dirname=%2F{+1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "push", .argn = 2, .helpz = "name file", .meth = "POST", .path = "/v2/files/upload?filename=%2F{+1}", .body = "@2", .ctyp = "application/octet-stream", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "fp-file-pcld";
pub const host = "api.pcloud.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/listfolder?path=%2F&access_token={keyv}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "push", .argn = 1, .helpz = "file", .meth = "POST", .path = "/uploadfile?path=%2F&access_token={keyv}", .body = "mult:file:1", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

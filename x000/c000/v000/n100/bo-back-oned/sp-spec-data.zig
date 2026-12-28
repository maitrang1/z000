const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "bo-back-oned";
pub const host = "graph.microsoft.com";
pub const auth = "oath|https://login.microsoftonline.com/{tent}/oauth2/v2.0/token|offline_access Files.ReadWrite";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "tent", "consumers" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "push", .argn = 2, .helpz = "file name", .meth = "PUT", .path = "/v1.0/me/drive/root:/backup/{2}:/content", .body = "@1", .ctyp = "application/octet-stream", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/v1.0/me/drive/root:/backup:/children", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

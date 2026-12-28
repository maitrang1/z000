const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "az-agen-zapr";
pub const host = "mcp.zapier.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "path", .meth = "POST", .path = "/{+1}", .body = "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}", .ctyp = "", .heds = &.{ .{ "accept", "application/json, text/event-stream" } }, .argv = &.{}, .need = &.{}, .anon = false } };

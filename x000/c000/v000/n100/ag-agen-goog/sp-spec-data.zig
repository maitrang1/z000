const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ag-agen-goog";
pub const host = "http://localhost:8000";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/list-apps", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "mkse", .argn = 3, .helpz = "appn user sess", .meth = "POST", .path = "/apps/{1}/users/{2}/sessions/{3}", .body = "{}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "askz", .argn = 4, .helpz = "appn user sess text", .meth = "POST", .path = "/run", .body = "{\"appName\":\"{1}\",\"userId\":\"{2}\",\"sessionId\":\"{3}\",\"newMessage\":{\"role\":\"user\",\"parts\":[{\"text\":\"{4}\"}]}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

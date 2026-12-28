const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ab-anim-bang";
pub const host = "api.bgm.tv";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{ .{ "user-agent", "z000-app/1.0 ({cont})" } };
pub const vars: []const [2][]const u8 = &.{ .{ "cont", "" } };
pub const need: []const []const u8 = &.{ "cont" };
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "qury", .meth = "POST", .path = "/v0/search/subjects?limit=10", .body = "{\"keyword\":\"{1}\",\"filter\":{\"type\":[2]}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cont" }, .anon = false }, .{ .name = "show", .argn = 1, .helpz = "iden", .meth = "GET", .path = "/v0/subjects/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cont" }, .anon = false } };

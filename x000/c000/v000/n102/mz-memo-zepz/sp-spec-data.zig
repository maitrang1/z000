const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mz-memo-zepz";
pub const host = "api.getzep.com";
pub const auth = "head|authorization|Api-Key ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "mkse", .argn = 2, .helpz = "thrd user", .meth = "POST", .path = "/api/v2/threads", .body = "{\"thread_id\":\"{1}\",\"user_id\":\"{2}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "save", .argn = 2, .helpz = "thrd text", .meth = "POST", .path = "/api/v2/threads/{1}/messages", .body = "{\"messages\":[{\"role\":\"user\",\"content\":\"{2}\"}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "ctxz", .argn = 1, .helpz = "thrd", .meth = "GET", .path = "/api/v2/threads/{1}/context", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

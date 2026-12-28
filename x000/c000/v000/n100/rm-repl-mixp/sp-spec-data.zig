const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rm-repl-mixp";
pub const host = "data.mixpanel.com";
pub const auth = "basc";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "proj", "" } };
pub const need: []const []const u8 = &.{ "proj" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 2, .helpz = "from till", .meth = "GET", .path = "/api/2.0/export?from_date={1}&to_date={2}&project_id={proj}&event=%5B%22%24mp_session_record%22%5D", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "proj" }, .anon = false } };

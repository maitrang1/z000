const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sj-sand-judg";
pub const host = "judge0-ce.p.rapidapi.com";
pub const auth = "head|x-rapidapi-key";
pub const heds: []const [2][]const u8 = &.{ .{ "x-rapidapi-host", "judge0-ce.p.rapidapi.com" } };
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "runz", .argn = 2, .helpz = "lang file", .meth = "POST", .path = "/submissions?base64_encoded=true&wait=true", .body = "{\"language_id\":{+1},\"source_code\":\"{b64:2}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "lang", .argn = 0, .helpz = "", .meth = "GET", .path = "/languages", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

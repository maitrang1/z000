const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ft-full-turs";
pub const host = "";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 2, .helpz = "tabl term", .meth = "POST", .path = "/v2/pipeline", .body = "{\"requests\":[{\"type\":\"execute\",\"stmt\":{\"sql\":\"SELECT * FROM {+1} WHERE {+1} MATCH ? LIMIT 20\",\"args\":[{\"type\":\"text\",\"value\":\"{2}\"}]}},{\"type\":\"close\"}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

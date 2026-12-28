const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ls-logs-seqz";
pub const host = "http://localhost:5341";
pub const auth = "head|x-seq-apikey";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 1, .helpz = "text", .meth = "POST", .path = "/ingest/clef", .body = "{\"@t\":\"{nowz}\",\"@mt\":\"{1}\"}", .ctyp = "application/vnd.serilog.clef", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "find", .argn = 1, .helpz = "qury", .meth = "GET", .path = "/api/events?filter={1}&count=20", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

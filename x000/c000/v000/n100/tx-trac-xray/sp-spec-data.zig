const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "tx-trac-xray";
pub const host = "xray.{regn}.amazonaws.com";
pub const auth = "awsz|xray";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 2, .helpz = "strt endz", .meth = "POST", .path = "/TraceSummaries", .body = "{\"StartTime\":{+1},\"EndTime\":{+2}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "show", .argn = 1, .helpz = "iden", .meth = "POST", .path = "/Traces", .body = "{\"TraceIds\":[\"{1}\"]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

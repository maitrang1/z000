const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "jl-jobs-lamb";
pub const host = "lambda.{regn}.amazonaws.com";
pub const auth = "awsz|lambda";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "func data", .meth = "POST", .path = "/2015-03-31/functions/{1}/invocations", .body = "{+2}", .ctyp = "", .heds = &.{ .{ "x-amz-invocation-type", "Event" } }, .argv = &.{}, .need = &.{}, .anon = false } };

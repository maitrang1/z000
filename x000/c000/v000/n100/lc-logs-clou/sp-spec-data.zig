const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "lc-logs-clou";
pub const host = "logs.{regn}.amazonaws.com";
pub const auth = "awsz|logs";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/", .body = "{}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "Logs_20140328.DescribeLogGroups" } }, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "find", .argn = 2, .helpz = "grup text", .meth = "POST", .path = "/", .body = "{\"logGroupName\":\"{1}\",\"filterPattern\":\"{2}\",\"limit\":50}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "Logs_20140328.FilterLogEvents" } }, .argv = &.{}, .need = &.{}, .anon = false } };

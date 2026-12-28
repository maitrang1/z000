const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ws-work-step";
pub const host = "states.{regn}.amazonaws.com";
pub const auth = "awsz|states";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" }, .{ "marn", "" } };
pub const need: []const []const u8 = &.{ "marn" };
pub const cmds = [_]Cmdz{ .{ .name = "strt", .argn = 1, .helpz = "data", .meth = "POST", .path = "/", .body = "{\"stateMachineArn\":\"{marn}\",\"input\":\"{1}\"}", .ctyp = "application/x-amz-json-1.0", .heds = &.{ .{ "x-amz-target", "AWSStepFunctions.StartExecution" } }, .argv = &.{}, .need = &.{ "marn" }, .anon = false }, .{ .name = "show", .argn = 1, .helpz = "earn", .meth = "POST", .path = "/", .body = "{\"executionArn\":\"{1}\"}", .ctyp = "application/x-amz-json-1.0", .heds = &.{ .{ "x-amz-target", "AWSStepFunctions.DescribeExecution" } }, .argv = &.{}, .need = &.{}, .anon = false } };

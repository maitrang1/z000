const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "hs-hook-snsz";
pub const host = "sns.{regn}.amazonaws.com";
pub const auth = "awsz|sns";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" }, .{ "tarn", "" } };
pub const need: []const []const u8 = &.{ "tarn" };
pub const cmds = [_]Cmdz{ .{ .name = "subs", .argn = 1, .helpz = "urlz", .meth = "POST", .path = "/", .body = "Action=Subscribe&Protocol=https&Endpoint={1}&Version=2010-03-31&TopicArn={tarn}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{ "tarn" }, .anon = false }, .{ .name = "push", .argn = 1, .helpz = "text", .meth = "POST", .path = "/", .body = "Action=Publish&Message={1}&Version=2010-03-31&TopicArn={tarn}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{ "tarn" }, .anon = false } };

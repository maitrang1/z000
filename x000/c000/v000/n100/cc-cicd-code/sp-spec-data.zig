const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cc-cicd-code";
pub const host = "codebuild.{regn}.amazonaws.com";
pub const auth = "awsz|codebuild";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "buld", .argn = 1, .helpz = "proj", .meth = "POST", .path = "/", .body = "{\"projectName\":\"{1}\"}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "CodeBuild_20161006.StartBuild" } }, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "show", .argn = 1, .helpz = "iden", .meth = "POST", .path = "/", .body = "{\"ids\":[\"{1}\"]}", .ctyp = "application/x-amz-json-1.1", .heds = &.{ .{ "x-amz-target", "CodeBuild_20161006.BatchGetBuilds" } }, .argv = &.{}, .need = &.{}, .anon = false } };

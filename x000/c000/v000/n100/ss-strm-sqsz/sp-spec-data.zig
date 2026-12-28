const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ss-strm-sqsz";
pub const host = "sqs.{regn}.amazonaws.com";
pub const auth = "awsz|sqs";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" }, .{ "qurl", "" } };
pub const need: []const []const u8 = &.{ "qurl" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 1, .helpz = "text", .meth = "POST", .path = "/", .body = "{\"QueueUrl\":\"{qurl}\",\"MessageBody\":\"{1}\"}", .ctyp = "application/x-amz-json-1.0", .heds = &.{ .{ "x-amz-target", "AmazonSQS.SendMessage" } }, .argv = &.{}, .need = &.{ "qurl" }, .anon = false }, .{ .name = "recv", .argn = 0, .helpz = "", .meth = "POST", .path = "/", .body = "{\"QueueUrl\":\"{qurl}\",\"MaxNumberOfMessages\":10,\"WaitTimeSeconds\":10}", .ctyp = "application/x-amz-json-1.0", .heds = &.{ .{ "x-amz-target", "AmazonSQS.ReceiveMessage" } }, .argv = &.{}, .need = &.{ "qurl" }, .anon = false } };

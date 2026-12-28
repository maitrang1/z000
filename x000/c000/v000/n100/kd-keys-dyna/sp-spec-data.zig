const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "kd-keys-dyna";
pub const host = "dynamodb.{regn}.amazonaws.com";
pub const auth = "awsz|dynamodb";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "regn", "us-east-1" }, .{ "tabl", "" } };
pub const need: []const []const u8 = &.{ "tabl" };
pub const cmds = [_]Cmdz{ .{ .name = "getz", .argn = 1, .helpz = "keyz", .meth = "POST", .path = "/", .body = "{\"TableName\":\"{tabl}\",\"Key\":{\"pk\":{\"S\":\"{1}\"}}}", .ctyp = "application/x-amz-json-1.0", .heds = &.{ .{ "x-amz-target", "DynamoDB_20120810.GetItem" } }, .argv = &.{}, .need = &.{ "tabl" }, .anon = false }, .{ .name = "setz", .argn = 2, .helpz = "keyz valu", .meth = "POST", .path = "/", .body = "{\"TableName\":\"{tabl}\",\"Item\":{\"pk\":{\"S\":\"{1}\"},\"v\":{\"S\":\"{2}\"}}}", .ctyp = "application/x-amz-json-1.0", .heds = &.{ .{ "x-amz-target", "DynamoDB_20120810.PutItem" } }, .argv = &.{}, .need = &.{ "tabl" }, .anon = false } };

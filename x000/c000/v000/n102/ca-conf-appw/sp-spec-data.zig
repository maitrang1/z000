const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ca-conf-appw";
pub const host = "cloud.appwrite.io";
pub const auth = "head|x-appwrite-key";
pub const heds: []const [2][]const u8 = &.{ .{ "x-appwrite-project", "{proj}" } };
pub const vars: []const [2][]const u8 = &.{ .{ "proj", "" } };
pub const need: []const []const u8 = &.{ "proj" };
pub const cmds = [_]Cmdz{ .{ .name = "getz", .argn = 3, .helpz = "dbid coll docs", .meth = "GET", .path = "/v1/databases/{1}/collections/{2}/documents/{3}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "proj" }, .anon = false } };

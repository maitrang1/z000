const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sh-sign-hexc";
pub const host = "api.stack-auth.com";
pub const auth = "head|x-stack-secret-server-key";
pub const heds: []const [2][]const u8 = &.{ .{ "x-stack-project-id", "{proj}" }, .{ "x-stack-access-type", "server" } };
pub const vars: []const [2][]const u8 = &.{ .{ "proj", "" } };
pub const need: []const []const u8 = &.{ "proj" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/v1/users?limit=20", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "proj" }, .anon = false }, .{ .name = "getz", .argn = 1, .helpz = "iden", .meth = "GET", .path = "/api/v1/users/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "proj" }, .anon = false } };

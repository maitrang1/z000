const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ip-issu-plan";
pub const host = "api.plane.so";
pub const auth = "head|x-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "wksp", "" } };
pub const need: []const []const u8 = &.{ "wksp" };
pub const cmds = [_]Cmdz{ .{ .name = "proj", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/v1/workspaces/{wksp}/projects/", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "wksp" }, .anon = false }, .{ .name = "list", .argn = 1, .helpz = "proj", .meth = "GET", .path = "/api/v1/workspaces/{wksp}/projects/{1}/issues/", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "wksp" }, .anon = false } };

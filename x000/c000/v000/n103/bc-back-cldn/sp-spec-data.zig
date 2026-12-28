const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "bc-back-cldn";
pub const host = "api.cloudinary.com";
pub const auth = "basc";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "clnm", "" } };
pub const need: []const []const u8 = &.{ "clnm" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/v1_1/{clnm}/resources/image", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "clnm" }, .anon = false }, .{ .name = "push", .argn = 1, .helpz = "urlz", .meth = "POST", .path = "/v1_1/{clnm}/image/upload", .body = "file={1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{ "clnm" }, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cb-cicd-bitr";
pub const host = "api.bitrise.io";
pub const auth = "head|authorization";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/v0.1/apps", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "buld", .argn = 2, .helpz = "appi brch", .meth = "POST", .path = "/v0.1/apps/{1}/builds", .body = "{\"hook_info\":{\"type\":\"bitrise\"},\"build_params\":{\"branch\":\"{2}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

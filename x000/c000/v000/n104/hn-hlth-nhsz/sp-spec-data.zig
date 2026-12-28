const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "hn-hlth-nhsz";
pub const host = "sandbox.api.service.nhs.uk";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{ .{ "accept", "application/json" } };
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "helo", .argn = 0, .helpz = "", .meth = "GET", .path = "/hello-world/hello/world", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

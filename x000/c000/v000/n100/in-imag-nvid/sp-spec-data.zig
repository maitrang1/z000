const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "in-imag-nvid";
pub const host = "ai.api.nvidia.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "modl", "black-forest-labs/flux.1-schnell" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "make", .argn = 1, .helpz = "prmt", .meth = "POST", .path = "/v1/genai/{+modl}", .body = "{\"prompt\":\"{1}\"}", .ctyp = "", .heds = &.{ .{ "accept", "application/json" } }, .argv = &.{}, .need = &.{}, .anon = false } };

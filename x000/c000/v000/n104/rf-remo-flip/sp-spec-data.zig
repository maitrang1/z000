const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rf-remo-flip";
pub const host = "eval.featureflip.io";
pub const auth = "head|authorization";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "eval", .argn = 2, .helpz = "flag user", .meth = "POST", .path = "/v1/sdk/evaluate", .body = "{\"flagKey\":\"{1}\",\"context\":{\"userId\":\"{2}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

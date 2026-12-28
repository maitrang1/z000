const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "hp-hook-psth";
pub const host = "api.posthook.io";
pub const auth = "head|x-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "plan", .argn = 3, .helpz = "path time body", .meth = "POST", .path = "/v1/hooks", .body = "{\"path\":\"{1}\",\"postAt\":\"{2}\",\"data\":{+3}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "getz", .argn = 1, .helpz = "iden", .meth = "GET", .path = "/v1/hooks/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

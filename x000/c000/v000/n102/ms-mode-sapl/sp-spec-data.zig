const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ms-mode-sapl";
pub const host = "api.sapling.ai";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "prof", .argn = 1, .helpz = "text", .meth = "POST", .path = "/api/v1/profanity", .body = "{\"key\":\"{keyv}\",\"text\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "tone", .argn = 1, .helpz = "text", .meth = "POST", .path = "/api/v1/tone", .body = "{\"key\":\"{keyv}\",\"text\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sf-spea-fish";
pub const host = "api.fish.audio";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "modl", "s1" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "spea", .argn = 1, .helpz = "text", .meth = "POST", .path = "/v1/tts", .body = "{\"text\":\"{1}\",\"format\":\"mp3\"}", .ctyp = "", .heds = &.{ .{ "model", "{modl}" } }, .argv = &.{}, .need = &.{}, .anon = false } };

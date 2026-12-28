const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mc-mine-cldm";
pub const host = "api.cloudmersive.com";
pub const auth = "head|apikey";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "sent", .argn = 1, .helpz = "text", .meth = "POST", .path = "/nlp-v2/analytics/sentiment", .body = "{\"TextToAnalyze\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "lang", .argn = 1, .helpz = "text", .meth = "POST", .path = "/nlp-v2/language/detect", .body = "{\"TextToDetect\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

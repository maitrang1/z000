const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "lv-lang-verc";
pub const host = "ai-gateway.vercel.sh";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "modl", "openai/gpt-5-mini" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "askz", .argn = 1, .helpz = "prmt", .meth = "POST", .path = "/v1/chat/completions", .body = "{\"model\":\"{modl}\",\"messages\":[{\"role\":\"user\",\"content\":\"{1}\"}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/v1/models", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

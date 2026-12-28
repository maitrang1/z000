const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "vm-view-mdsc";
pub const host = "api-inference.modelscope.cn";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "modl", "Qwen/Qwen2.5-VL-72B-Instruct" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "askz", .argn = 2, .helpz = "prmt file", .meth = "POST", .path = "/v1/chat/completions", .body = "{\"model\":\"{modl}\",\"messages\":[{\"role\":\"user\",\"content\":[{\"type\":\"text\",\"text\":\"{1}\"},{\"type\":\"image_url\",\"image_url\":{\"url\":\"data:image/jpeg;base64,{b64:2}\"}}]}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

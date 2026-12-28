const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sg-spee-goog";
pub const host = "speech.googleapis.com";
pub const auth = "head|x-goog-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "lang", "vi-VN" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "tran", .argn = 1, .helpz = "file", .meth = "POST", .path = "/v1/speech:recognize", .body = "{\"config\":{\"languageCode\":\"{lang}\",\"enableAutomaticPunctuation\":true},\"audio\":{\"content\":\"{b64:1}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

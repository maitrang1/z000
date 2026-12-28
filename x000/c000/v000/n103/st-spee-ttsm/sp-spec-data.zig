const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "st-spee-ttsm";
pub const host = "api.ttsmaker.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "voic", "147" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "make", .argn = 1, .helpz = "text", .meth = "POST", .path = "/v1/create-tts-order", .body = "{\"token\":\"{keyv}\",\"text\":\"{1}\",\"voice_id\":{+voic},\"audio_format\":\"mp3\",\"audio_speed\":1.0,\"audio_volume\":0}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "voic", .argn = 0, .helpz = "", .meth = "GET", .path = "/v1/get-voice-list?token={keyv}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

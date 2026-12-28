const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mg-mode-gemi";
pub const host = "generativelanguage.googleapis.com";
pub const auth = "head|x-goog-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "modl", "gemini-3.5-flash-lite" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "chek", .argn = 1, .helpz = "text", .meth = "POST", .path = "/v1beta/models/{modl}:generateContent", .body = "{\"systemInstruction\":{\"parts\":[{\"text\":\"You are a content moderator. Reply JSON: {\\\"flag\\\":bool,\\\"cats\\\":[string]}.\"}]},\"contents\":[{\"parts\":[{\"text\":\"{1}\"}]}],\"generationConfig\":{\"responseMimeType\":\"application/json\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

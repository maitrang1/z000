const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "qg-queu-goog";
pub const host = "cloudtasks.googleapis.com";
pub const auth = "oath|https://oauth2.googleapis.com/token";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "proj", "" }, .{ "regn", "us-central1" }, .{ "queu", "" } };
pub const need: []const []const u8 = &.{ "proj", "queu" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 1, .helpz = "urlz", .meth = "POST", .path = "/v2/projects/{proj}/locations/{regn}/queues/{queu}/tasks", .body = "{\"task\":{\"httpRequest\":{\"url\":\"{1}\",\"httpMethod\":\"POST\"}}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "proj", "queu" }, .anon = false }, .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/v2/projects/{proj}/locations/{regn}/queues/{queu}/tasks", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "proj", "queu" }, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "pt-push-tele";
pub const host = "api.telegram.org";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "chat", "" } };
pub const need: []const []const u8 = &.{ "chat" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 1, .helpz = "text", .meth = "POST", .path = "/bot{+keyv}/sendMessage", .body = "{\"chat_id\":\"{chat}\",\"text\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "chat" }, .anon = false }, .{ .name = "seen", .argn = 0, .helpz = "", .meth = "GET", .path = "/bot{+keyv}/getUpdates", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

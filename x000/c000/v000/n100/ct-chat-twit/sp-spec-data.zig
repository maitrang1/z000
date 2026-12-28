const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ct-chat-twit";
pub const host = "api.twitch.tv";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{ .{ "client-id", "{clid}" } };
pub const vars: []const [2][]const u8 = &.{ .{ "clid", "" }, .{ "bcst", "" }, .{ "send", "" } };
pub const need: []const []const u8 = &.{ "clid", "bcst", "send" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 1, .helpz = "text", .meth = "POST", .path = "/helix/chat/messages", .body = "{\"broadcaster_id\":\"{bcst}\",\"sender_id\":\"{send}\",\"message\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "clid", "bcst", "send" }, .anon = false }, .{ .name = "user", .argn = 1, .helpz = "logn", .meth = "GET", .path = "/helix/users?login={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "clid" }, .anon = false } };

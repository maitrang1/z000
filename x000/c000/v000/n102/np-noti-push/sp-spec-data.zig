const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "np-noti-push";
pub const host = "{inst}.pushnotifications.pusher.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "inst", "" } };
pub const need: []const []const u8 = &.{ "inst" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 3, .helpz = "intr titl text", .meth = "POST", .path = "/publish_api/v1/instances/{inst}/publishes/interests", .body = "{\"interests\":[\"{1}\"],\"web\":{\"notification\":{\"title\":\"{2}\",\"body\":\"{3}\"}}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "inst" }, .anon = false } };

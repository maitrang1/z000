const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "np-noti-peng";
pub const host = "api.pushengage.com";
pub const auth = "head|api_key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 3, .helpz = "titl text urlz", .meth = "POST", .path = "/apiv1/notifications", .body = "notification_title={1}&notification_message={2}&notification_url={3}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

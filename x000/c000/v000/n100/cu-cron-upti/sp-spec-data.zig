const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cu-cron-upti";
pub const host = "api.uptimerobot.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/v2/getMonitors", .body = "api_key={keyv}&format=json", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "make", .argn = 2, .helpz = "name urlz", .meth = "POST", .path = "/v2/newMonitor", .body = "api_key={keyv}&format=json&type=1&friendly_name={1}&url={2}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

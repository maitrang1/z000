const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cc-cale-calz";
pub const host = "api.cal.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "book", .argn = 0, .helpz = "", .meth = "GET", .path = "/v2/bookings", .body = "", .ctyp = "", .heds = &.{ .{ "cal-api-version", "2024-08-13" } }, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "type", .argn = 0, .helpz = "", .meth = "GET", .path = "/v2/event-types", .body = "", .ctyp = "", .heds = &.{ .{ "cal-api-version", "2024-06-14" } }, .argv = &.{}, .need = &.{}, .anon = false } };

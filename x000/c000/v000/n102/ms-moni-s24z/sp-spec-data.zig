const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ms-moni-s24z";
pub const host = "www.site24x7.com";
pub const auth = "oath|https://accounts.zoho.com/oauth/v2/token||Zoho-oauthtoken ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "live", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/current_status", .body = "", .ctyp = "", .heds = &.{ .{ "accept", "application/json; version=2.0" } }, .argv = &.{}, .need = &.{}, .anon = false } };

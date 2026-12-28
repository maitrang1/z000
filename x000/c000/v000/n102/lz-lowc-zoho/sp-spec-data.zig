const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "lz-lowc-zoho";
pub const host = "www.zohoapis.com";
pub const auth = "oath|https://accounts.zoho.com/oauth/v2/token||Zoho-oauthtoken ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "ownr", "" } };
pub const need: []const []const u8 = &.{ "ownr" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 2, .helpz = "appn rept", .meth = "GET", .path = "/creator/v2.1/data/{ownr}/{1}/report/{2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "ownr" }, .anon = false } };

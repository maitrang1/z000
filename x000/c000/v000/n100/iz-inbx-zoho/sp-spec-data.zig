const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "iz-inbx-zoho";
pub const host = "mail.zoho.com";
pub const auth = "oath|https://accounts.zoho.com/oauth/v2/token||Zoho-oauthtoken ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "acct", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/accounts", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "list", .argn = 1, .helpz = "acid", .meth = "GET", .path = "/api/accounts/{1}/messages/view?limit=20", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

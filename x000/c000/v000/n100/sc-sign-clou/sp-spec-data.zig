const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sc-sign-clou";
pub const host = "api.cloudflare.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "acct", "" } };
pub const need: []const []const u8 = &.{ "acct" };
pub const cmds = [_]Cmdz{ .{ .name = "apps", .argn = 0, .helpz = "", .meth = "GET", .path = "/client/v4/accounts/{acct}/access/apps", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct" }, .anon = false }, .{ .name = "user", .argn = 0, .helpz = "", .meth = "GET", .path = "/client/v4/accounts/{acct}/access/users", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct" }, .anon = false } };

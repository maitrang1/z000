const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "vc-vuln-clou";
pub const host = "api.cloudflare.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "acct", "" } };
pub const need: []const []const u8 = &.{ "acct" };
pub const cmds = [_]Cmdz{ .{ .name = "scan", .argn = 1, .helpz = "urlz", .meth = "POST", .path = "/client/v4/accounts/{acct}/urlscanner/v2/scan", .body = "{\"url\":\"{1}\",\"visibility\":\"Unlisted\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct" }, .anon = false }, .{ .name = "rslt", .argn = 1, .helpz = "uuid", .meth = "GET", .path = "/client/v4/accounts/{acct}/urlscanner/v2/result/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct" }, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sc-secr-clou";
pub const host = "api.cloudflare.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "acct", "" } };
pub const need: []const []const u8 = &.{ "acct" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "scpt", .meth = "GET", .path = "/client/v4/accounts/{acct}/workers/scripts/{1}/secrets", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct" }, .anon = false }, .{ .name = "putz", .argn = 3, .helpz = "scpt name file", .meth = "PUT", .path = "/client/v4/accounts/{acct}/workers/scripts/{1}/secrets", .body = "{\"name\":\"{2}\",\"text\":\"{file:3}\",\"type\":\"secret_text\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct" }, .anon = false } };

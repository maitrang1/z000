const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ws-webs-sant";
pub const host = "api.scrapingant.com";
pub const auth = "head|x-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "page", .argn = 1, .helpz = "urlz", .meth = "GET", .path = "/v2/general?url={1}&browser=false", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

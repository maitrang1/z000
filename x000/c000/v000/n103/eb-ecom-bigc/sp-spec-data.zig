const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "eb-ecom-bigc";
pub const host = "api.bigcommerce.com";
pub const auth = "head|x-auth-token";
pub const heds: []const [2][]const u8 = &.{ .{ "accept", "application/json" } };
pub const vars: []const [2][]const u8 = &.{ .{ "stor", "" } };
pub const need: []const []const u8 = &.{ "stor" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/stores/{stor}/v3/catalog/products?limit=10", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "stor" }, .anon = false }, .{ .name = "ordr", .argn = 0, .helpz = "", .meth = "GET", .path = "/stores/{stor}/v2/orders?limit=10", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "stor" }, .anon = false } };

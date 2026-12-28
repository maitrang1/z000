const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ep-ecom-payh";
pub const host = "payhip.com";
pub const auth = "head|payhip-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "prod", "" } };
pub const need: []const []const u8 = &.{ "prod" };
pub const cmds = [_]Cmdz{ .{ .name = "lics", .argn = 1, .helpz = "code", .meth = "GET", .path = "/api/v1/license/verify?license_key={1}&product_link={prod}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "prod" }, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ss-ship-ship";
pub const host = "api.shipengine.com";
pub const auth = "head|api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "carr", .argn = 0, .helpz = "", .meth = "GET", .path = "/v1/carriers", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "addr", .argn = 5, .helpz = "line city stat zipc ctry", .meth = "POST", .path = "/v1/addresses/validate", .body = "[{\"address_line1\":\"{1}\",\"city_locality\":\"{2}\",\"state_province\":\"{3}\",\"postal_code\":\"{4}\",\"country_code\":\"{5}\"}]", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

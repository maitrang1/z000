const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "td-trns-digt";
pub const host = "api.digitransit.fi";
pub const auth = "head|digitransit-subscription-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "stop", .argn = 1, .helpz = "name", .meth = "POST", .path = "/routing/v2/hsl/gtfs/v1", .body = "{\"query\":\"query($n:String!){stops(name:$n){ gtfsId name }}\",\"variables\":{\"n\":\"{1}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

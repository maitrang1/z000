const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "wm-weat-metn";
pub const host = "api.met.no";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{ .{ "user-agent", "z000-app/1.0 {cont}" } };
pub const vars: []const [2][]const u8 = &.{ .{ "cont", "" } };
pub const need: []const []const u8 = &.{ "cont" };
pub const cmds = [_]Cmdz{ .{ .name = "fore", .argn = 2, .helpz = "lati long", .meth = "GET", .path = "/weatherapi/locationforecast/2.0/compact?lat={1}&lon={2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cont" }, .anon = false } };

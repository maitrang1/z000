const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "gr-game-rsge";
pub const host = "prices.runescape.wiki";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{ .{ "user-agent", "z000-app/1.0 ({cont})" } };
pub const vars: []const [2][]const u8 = &.{ .{ "cont", "" } };
pub const need: []const []const u8 = &.{ "cont" };
pub const cmds = [_]Cmdz{ .{ .name = "last", .argn = 1, .helpz = "item", .meth = "GET", .path = "/api/v1/osrs/latest?id={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cont" }, .anon = false }, .{ .name = "mapz", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/v1/osrs/mapping", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cont" }, .anon = false } };

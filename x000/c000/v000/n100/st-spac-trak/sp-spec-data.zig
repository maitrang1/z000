const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "st-spac-trak";
pub const host = "www.space-track.org";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "tlez", .argn = 1, .helpz = "nrad", .meth = "POST", .path = "/ajaxauth/login", .body = "identity={user}&password={pass}&query=https%3A%2F%2Fwww.space-track.org%2Fbasicspacedata%2Fquery%2Fclass%2Fgp%2FNORAD_CAT_ID%2F{1}%2Fformat%2Fjson", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

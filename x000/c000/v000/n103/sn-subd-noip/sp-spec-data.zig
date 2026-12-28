const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sn-subd-noip";
pub const host = "dynupdate.no-ip.com";
pub const auth = "basc";
pub const heds: []const [2][]const u8 = &.{ .{ "user-agent", "z000-app/1.0 {cont}" } };
pub const vars: []const [2][]const u8 = &.{ .{ "cont", "" } };
pub const need: []const []const u8 = &.{ "cont" };
pub const cmds = [_]Cmdz{ .{ .name = "push", .argn = 2, .helpz = "name addr", .meth = "GET", .path = "/nic/update?hostname={1}&myip={2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "cont" }, .anon = false } };

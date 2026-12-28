const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "fa-flow-appz";
pub const host = "script.googleapis.com";
pub const auth = "oath|https://oauth2.googleapis.com/token";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "depl", "" } };
pub const need: []const []const u8 = &.{ "depl" };
pub const cmds = [_]Cmdz{ .{ .name = "runz", .argn = 1, .helpz = "func", .meth = "POST", .path = "/v1/scripts/{depl}:run", .body = "{\"function\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "depl" }, .anon = false } };

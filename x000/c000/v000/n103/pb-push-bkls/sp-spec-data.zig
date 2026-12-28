const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "pb-push-bkls";
pub const host = "api.backendless.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "appz", "" } };
pub const need: []const []const u8 = &.{ "appz" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "chan text", .meth = "POST", .path = "/{appz}/{+keyv}/messaging/{1}", .body = "{\"message\":\"{2}\",\"publisherId\":\"z000-app\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "appz" }, .anon = false } };

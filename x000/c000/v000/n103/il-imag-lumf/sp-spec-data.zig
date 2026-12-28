const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "il-imag-lumf";
pub const host = "api.lumenfall.ai";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "modl", "" } };
pub const need: []const []const u8 = &.{ "modl" };
pub const cmds = [_]Cmdz{ .{ .name = "make", .argn = 1, .helpz = "prmt", .meth = "POST", .path = "/openai/v1/images/generations", .body = "{\"model\":\"{modl}\",\"prompt\":\"{1}\",\"n\":1}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "modl" }, .anon = false } };

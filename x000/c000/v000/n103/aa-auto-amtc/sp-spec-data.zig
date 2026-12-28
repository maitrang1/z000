const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "aa-auto-amtc";
pub const host = "http://localhost:3000";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "link", .argn = 0, .helpz = "", .meth = "SAYZ", .path = "https://automatisch.io/docs", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = true }, .{ .name = "hook", .argn = 2, .helpz = "flow body", .meth = "POST", .path = "/webhooks/flows/{1}", .body = "{+2}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

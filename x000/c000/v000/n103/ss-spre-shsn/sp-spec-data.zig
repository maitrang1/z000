const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ss-spre-shsn";
pub const host = "api.sheetson.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{ .{ "x-spreadsheet-id", "{shid}" } };
pub const vars: []const [2][]const u8 = &.{ .{ "shid", "" } };
pub const need: []const []const u8 = &.{ "shid" };
pub const cmds = [_]Cmdz{ .{ .name = "rows", .argn = 1, .helpz = "shet", .meth = "GET", .path = "/v2/sheets/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "shid" }, .anon = false } };

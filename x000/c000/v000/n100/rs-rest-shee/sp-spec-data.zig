const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rs-rest-shee";
pub const host = "sheets.googleapis.com";
pub const auth = "oath|https://oauth2.googleapis.com/token";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "shid", "" } };
pub const need: []const []const u8 = &.{ "shid" };
pub const cmds = [_]Cmdz{ .{ .name = "getz", .argn = 1, .helpz = "rang", .meth = "GET", .path = "/v4/spreadsheets/{shid}/values/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "shid" }, .anon = false }, .{ .name = "adda", .argn = 2, .helpz = "rang rows", .meth = "POST", .path = "/v4/spreadsheets/{shid}/values/{1}:append?valueInputOption=USER_ENTERED", .body = "{\"values\":{+2}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "shid" }, .anon = false } };

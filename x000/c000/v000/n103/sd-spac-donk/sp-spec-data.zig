const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sd-spac-donk";
pub const host = "api.nasa.gov";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "flar", .argn = 2, .helpz = "from till", .meth = "GET", .path = "/DONKI/FLR?startDate={1}&endDate={2}&api_key={keyv}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "cmes", .argn = 2, .helpz = "from till", .meth = "GET", .path = "/DONKI/CME?startDate={1}&endDate={2}&api_key={keyv}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

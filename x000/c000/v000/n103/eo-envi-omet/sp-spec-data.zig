const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "eo-envi-omet";
pub const host = "marine-api.open-meteo.com";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "wave", .argn = 2, .helpz = "lati long", .meth = "GET", .path = "/v1/marine?latitude={1}&longitude={2}&hourly=wave_height", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "flod", .argn = 2, .helpz = "lati long", .meth = "GET", .path = "https://flood-api.open-meteo.com/v1/flood?latitude={1}&longitude={2}&daily=river_discharge", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

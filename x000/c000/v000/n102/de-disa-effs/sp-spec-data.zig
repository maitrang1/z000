const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "de-disa-effs";
pub const host = "maps.effis.emergency.copernicus.eu";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "cape", .argn = 0, .helpz = "", .meth = "GET", .path = "/effis?service=WMS&request=GetCapabilities", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "link", .argn = 0, .helpz = "", .meth = "SAYZ", .path = "https://forest-fire.emergency.copernicus.eu/apps/effis_current_situation/", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = true } };

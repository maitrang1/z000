const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mg-maps-gibs";
pub const host = "gibs.earthdata.nasa.gov";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "tile", .argn = 4, .helpz = "date zoom rowz colm", .meth = "GET", .path = "/wmts/epsg3857/best/MODIS_Terra_CorrectedReflectance_TrueColor/default/{1}/GoogleMapsCompatible_Level9/{2}/{3}/{4}.jpg", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

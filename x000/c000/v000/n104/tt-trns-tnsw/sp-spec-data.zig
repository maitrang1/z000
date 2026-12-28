const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "tt-trns-tnsw";
pub const host = "api.transport.nsw.gov.au";
pub const auth = "head|authorization|apikey ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "stop", .argn = 1, .helpz = "name", .meth = "GET", .path = "/v1/tp/stop_finder?outputFormat=rapidJSON&type_sf=any&name_sf={1}&coordOutputFormat=EPSG%3A4326", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

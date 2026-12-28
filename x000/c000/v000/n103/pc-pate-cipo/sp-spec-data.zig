const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "pc-pate-cipo";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "link", .argn = 1, .helpz = "qury", .meth = "SAYZ", .path = "https://ised-isde.canada.ca/cipo/search/trademark?query={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = true }, .{ .name = "data", .argn = 0, .helpz = "", .meth = "SAYZ", .path = "https://ised-isde.canada.ca/site/canadian-intellectual-property-office/en/canadian-intellectual-property-statistics", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = true } };

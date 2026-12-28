const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "vc-view-cldm";
pub const host = "api.cloudmersive.com";
pub const auth = "head|apikey";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "desc", .argn = 1, .helpz = "file", .meth = "POST", .path = "/image/recognize/describe", .body = "mult:imageFile:1", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "dtct", .argn = 1, .helpz = "file", .meth = "POST", .path = "/image/recognize/detect-objects", .body = "mult:imageFile:1", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

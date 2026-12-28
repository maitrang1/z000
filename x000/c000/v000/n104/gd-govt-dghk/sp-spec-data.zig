const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "gd-govt-dghk";
pub const host = "api.data.gov.hk";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "file", .argn = 1, .helpz = "date", .meth = "GET", .path = "/v1/historical-archive/list-files?start={1}&end={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "vers", .argn = 2, .helpz = "urlz date", .meth = "GET", .path = "/v1/historical-archive/list-file-versions?url={1}&start={2}&end={2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

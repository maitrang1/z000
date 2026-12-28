const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "qs-qual-semg";
pub const host = "semgrep.dev";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "orgs", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/v1/deployments", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "find", .argn = 1, .helpz = "slug", .meth = "GET", .path = "/api/v1/deployments/{1}/findings", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "scan", .argn = 1, .helpz = "dire", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "semgrep", "scan", "--config", "auto", "{1}" }, .need = &.{}, .anon = true } };

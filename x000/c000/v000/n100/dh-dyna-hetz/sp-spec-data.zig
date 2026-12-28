const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "dh-dyna-hetz";
pub const host = "api.hetzner.cloud";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "setz", .argn = 3, .helpz = "zone name addr", .meth = "POST", .path = "/v1/zones/{1}/rrsets/{2}/A/actions/set_records", .body = "{\"records\":[{\"value\":\"{3}\"}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "recs", .argn = 1, .helpz = "zone", .meth = "GET", .path = "/v1/zones/{1}/rrsets", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

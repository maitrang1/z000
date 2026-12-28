const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "dg-dnsz-gand";
pub const host = "api.gandi.net";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "recs", .argn = 1, .helpz = "domn", .meth = "GET", .path = "/v5/livedns/domains/{1}/records", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "setz", .argn = 3, .helpz = "domn name addr", .meth = "PUT", .path = "/v5/livedns/domains/{1}/records/{2}/A", .body = "{\"rrset_values\":[\"{3}\"],\"rrset_ttl\":300}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

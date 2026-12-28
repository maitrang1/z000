const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ea-erro-axio";
pub const host = "api.axiom.co";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "dset json", .meth = "POST", .path = "/v1/datasets/{1}/ingest", .body = "[{+2}]", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "qury", .argn = 1, .helpz = "aplq", .meth = "POST", .path = "/v1/datasets/_apl?format=tabular", .body = "{\"apl\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

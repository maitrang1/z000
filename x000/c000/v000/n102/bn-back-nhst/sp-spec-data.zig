const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "bn-back-nhst";
pub const host = "{subd}.graphql.{regn}.nhost.run";
pub const auth = "head|x-hasura-admin-secret";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "subd", "" }, .{ "regn", "" } };
pub const need: []const []const u8 = &.{ "subd", "regn" };
pub const cmds = [_]Cmdz{ .{ .name = "qury", .argn = 1, .helpz = "gqlz", .meth = "POST", .path = "/v1", .body = "{\"query\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "subd", "regn" }, .anon = false } };

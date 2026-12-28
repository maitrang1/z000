const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ho-hlth-optg";
pub const host = "api.platform.opentargets.org";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "qury", .meth = "POST", .path = "/api/v4/graphql", .body = "{\"query\":\"query($q:String!){ search(queryString:$q){ total hits { id name entity } } }\",\"variables\":{\"q\":\"{1}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

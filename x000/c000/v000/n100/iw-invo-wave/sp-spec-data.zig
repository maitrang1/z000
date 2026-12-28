const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "iw-invo-wave";
pub const host = "gql.waveapps.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/graphql/public", .body = "{\"query\":\"{businesses(page:1,pageSize:10){edges{node{id name invoices(page:1,pageSize:10){edges{node{id invoiceNumber status}}}}}}}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

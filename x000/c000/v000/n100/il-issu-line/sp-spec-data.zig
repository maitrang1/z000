const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "il-issu-line";
pub const host = "api.linear.app";
pub const auth = "head|authorization";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/graphql", .body = "{\"query\":\"{issues(first:20){nodes{identifier title state{ name }}}}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "make", .argn = 2, .helpz = "team titl", .meth = "POST", .path = "/graphql", .body = "{\"query\":\"mutation($t:String!,$n:String!){issueCreate(input:{teamId:$t,title:$n}){issue{identifier url}}}\",\"variables\":{\"t\":\"{1}\",\"n\":\"{2}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "team", .argn = 0, .helpz = "", .meth = "POST", .path = "/graphql", .body = "{\"query\":\"{teams{nodes{id name}}}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "pm-proj-mond";
pub const host = "api.monday.com";
pub const auth = "head|authorization";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/v2", .body = "{\"query\":\"{boards(limit:20){id name}}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "item", .argn = 2, .helpz = "bord name", .meth = "POST", .path = "/v2", .body = "{\"query\":\"mutation($b:ID!,$n:String!){create_item(board_id:$b,item_name:$n){ id }}\",\"variables\":{\"b\":\"{1}\",\"n\":\"{2}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "gd-game-dcrd";
pub const host = "deckofcardsapi.com";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "shfl", .argn = 1, .helpz = "numb", .meth = "GET", .path = "/api/deck/new/shuffle/?deck_count={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "draw", .argn = 2, .helpz = "iden numb", .meth = "GET", .path = "/api/deck/{1}/draw/?count={2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

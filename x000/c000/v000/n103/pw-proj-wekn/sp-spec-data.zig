const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "pw-proj-wekn";
pub const host = "";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "user", .meth = "GET", .path = "/api/users/{1}/boards", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "card", .argn = 2, .helpz = "brdz list", .meth = "GET", .path = "/api/boards/{1}/lists/{2}/cards", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

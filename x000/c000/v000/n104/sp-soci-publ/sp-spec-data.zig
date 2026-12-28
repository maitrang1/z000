const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sp-soci-publ";
pub const host = "api.publora.com";
pub const auth = "head|x-publora-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "drft", .argn = 2, .helpz = "plat text", .meth = "POST", .path = "/api/v1/create-post", .body = "{\"content\":\"{2}\",\"platforms\":[\"{1}\"]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

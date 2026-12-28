const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cd-cont-deca";
pub const host = "http://localhost:8081";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "serv", .argn = 0, .helpz = "", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "npx", "decap-server" }, .need = &.{}, .anon = true }, .{ .name = "list", .argn = 2, .helpz = "brch fold", .meth = "POST", .path = "/api/v1", .body = "{\"action\":\"entriesByFolder\",\"params\":{\"branch\":\"{1}\",\"folder\":\"{2}\",\"extension\":\"md\",\"depth\":1}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

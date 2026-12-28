const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "si-secr-infi";
pub const host = "app.infisical.com";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "wksp", "" }, .{ "envn", "dev" } };
pub const need: []const []const u8 = &.{ "wksp" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/api/v3/secrets/raw?workspaceId={wksp}&environment={envn}&secretPath=%2F", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "wksp" }, .anon = false } };

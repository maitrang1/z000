const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "fa-file-apit";
pub const host = "rest.apitemplate.io";
pub const auth = "head|x-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "make", .argn = 2, .helpz = "tmpl data", .meth = "POST", .path = "/v2/create-pdf?template_id={1}", .body = "{+2}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

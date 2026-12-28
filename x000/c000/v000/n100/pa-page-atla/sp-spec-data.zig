const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "pa-page-atla";
pub const host = "api.statuspage.io";
pub const auth = "head|authorization|OAuth ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "page", "" } };
pub const need: []const []const u8 = &.{ "page" };
pub const cmds = [_]Cmdz{ .{ .name = "comp", .argn = 0, .helpz = "", .meth = "GET", .path = "/v1/pages/{page}/components", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "page" }, .anon = false }, .{ .name = "inci", .argn = 2, .helpz = "name stat", .meth = "POST", .path = "/v1/pages/{page}/incidents", .body = "{\"incident\":{\"name\":\"{1}\",\"status\":\"{2}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "page" }, .anon = false } };

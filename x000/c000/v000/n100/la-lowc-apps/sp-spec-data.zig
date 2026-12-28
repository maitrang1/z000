const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "la-lowc-apps";
pub const host = "api.appsheet.com";
pub const auth = "head|applicationaccesskey";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "apid", "" } };
pub const need: []const []const u8 = &.{ "apid" };
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "tabl", .meth = "POST", .path = "/api/v2/apps/{apid}/tables/{1}/Action", .body = "{\"Action\":\"Find\",\"Properties\":{},\"Rows\":[]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "apid" }, .anon = false } };

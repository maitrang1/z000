const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "fd-full-docs";
pub const host = "{apid}-dsn.algolia.net";
pub const auth = "head|x-algolia-api-key";
pub const heds: []const [2][]const u8 = &.{ .{ "x-algolia-application-id", "{apid}" } };
pub const vars: []const [2][]const u8 = &.{ .{ "apid", "" }, .{ "indx", "" } };
pub const need: []const []const u8 = &.{ "apid", "indx" };
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "qury", .meth = "POST", .path = "/1/indexes/{indx}/query", .body = "{\"query\":\"{1}\",\"hitsPerPage\":10}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "apid", "indx" }, .anon = false } };

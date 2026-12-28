const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "oa-obje-azur";
pub const host = "{acct}.blob.core.windows.net";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "acct", "" }, .{ "cont", "" } };
pub const need: []const []const u8 = &.{ "acct", "cont" };
pub const cmds = [_]Cmdz{ .{ .name = "push", .argn = 2, .helpz = "file name", .meth = "PUT", .path = "/{cont}/{2}?{+keyv}", .body = "@1", .ctyp = "application/octet-stream", .heds = &.{ .{ "x-ms-blob-type", "BlockBlob" } }, .argv = &.{}, .need = &.{ "acct", "cont" }, .anon = false }, .{ .name = "pull", .argn = 1, .helpz = "name", .meth = "GET", .path = "/{cont}/{1}?{+keyv}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct", "cont" }, .anon = false }, .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/{cont}?restype=container&comp=list&{+keyv}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct", "cont" }, .anon = false } };

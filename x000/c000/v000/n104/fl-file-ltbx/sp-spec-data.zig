const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "fl-file-ltbx";
pub const host = "litterbox.catbox.moe";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "life", "24h" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "push", .argn = 1, .helpz = "file", .meth = "POST", .path = "/resources/internals/api.php", .body = "mult:fileToUpload:1:reqtype=fileupload&time={life}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

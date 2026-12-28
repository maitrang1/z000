const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ca-capt-akis";
pub const host = "rest.akismet.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "blog", "" } };
pub const need: []const []const u8 = &.{ "blog" };
pub const cmds = [_]Cmdz{ .{ .name = "chek", .argn = 2, .helpz = "addr text", .meth = "POST", .path = "/1.1/comment-check", .body = "api_key={keyv}&blog={blog}&user_ip={1}&comment_content={2}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{ "blog" }, .anon = false } };

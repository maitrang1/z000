const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ws-wrtc-strm";
pub const host = "video.stream-io-api.com";
pub const auth = "jwts|strm";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "apik", "" } };
pub const need: []const []const u8 = &.{ "apik" };
pub const cmds = [_]Cmdz{ .{ .name = "mkse", .argn = 2, .helpz = "call user", .meth = "POST", .path = "/api/v2/video/call/default/{1}?api_key={apik}", .body = "{\"data\":{\"created_by_id\":\"{2}\"}}", .ctyp = "", .heds = &.{ .{ "stream-auth-type", "jwt" } }, .argv = &.{}, .need = &.{ "apik" }, .anon = false } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ts-temp-slur";
pub const host = "api.mailslurp.com";
pub const auth = "head|x-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "make", .argn = 0, .helpz = "", .meth = "POST", .path = "/inboxes", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "wait", .argn = 1, .helpz = "inbx", .meth = "GET", .path = "/waitForLatestEmail?inboxId={1}&timeout=60000&unreadOnly=true", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

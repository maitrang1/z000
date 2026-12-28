const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mm-mail-mail";
pub const host = "api.mailgun.net";
pub const auth = "basc|api";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "domn", "" }, .{ "from", "" } };
pub const need: []const []const u8 = &.{ "domn", "from" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 3, .helpz = "dest subj text", .meth = "POST", .path = "/v3/{domn}/messages", .body = "from={from}&to={1}&subject={2}&text={3}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .argv = &.{}, .need = &.{ "domn", "from" }, .anon = false } };

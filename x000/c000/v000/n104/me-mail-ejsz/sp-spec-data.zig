const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "me-mail-ejsz";
pub const host = "api.emailjs.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "srvc", "" } };
pub const need: []const []const u8 = &.{ "srvc" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 3, .helpz = "tmpl addr text", .meth = "POST", .path = "/api/v1.0/email/send", .body = "{\"service_id\":\"{srvc}\",\"template_id\":\"{1}\",\"user_id\":\"{user}\",\"accessToken\":\"{pass}\",\"template_params\":{\"to_email\":\"{2}\",\"message\":\"{3}\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "srvc" }, .anon = false } };

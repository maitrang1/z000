const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mt-mail-trap";
pub const host = "send.api.mailtrap.io";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "from", "" } };
pub const need: []const []const u8 = &.{ "from" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 3, .helpz = "dest subj text", .meth = "POST", .path = "/api/send", .body = "{\"from\":{\"email\":\"{from}\"},\"to\":[{\"email\":\"{1}\"}],\"subject\":\"{2}\",\"text\":\"{3}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "from" }, .anon = false } };

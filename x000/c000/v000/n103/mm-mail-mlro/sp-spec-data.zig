const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "mm-mail-mlro";
pub const host = "smtp.maileroo.com";
pub const auth = "head|x-api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "from", "" } };
pub const need: []const []const u8 = &.{ "from" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 3, .helpz = "addr subj text", .meth = "POST", .path = "/api/v2/emails", .body = "{\"from\":{\"address\":\"{from}\"},\"to\":[{\"address\":\"{1}\"}],\"subject\":\"{2}\",\"plain\":\"{3}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "from" }, .anon = false } };

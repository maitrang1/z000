const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ld-loca-deep";
pub const host = "api-free.deepl.com";
pub const auth = "head|authorization|DeepL-Auth-Key ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "tran", .argn = 2, .helpz = "into text", .meth = "POST", .path = "/v2/translate", .body = "{\"target_lang\":\"{1}\",\"text\":[\"{2}\"]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "used", .argn = 0, .helpz = "", .meth = "GET", .path = "/v2/usage", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

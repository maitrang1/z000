const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cc-cdnz-cldy";
pub const host = "res.cloudinary.com";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "clod", "" }, .{ "prst", "" } };
pub const need: []const []const u8 = &.{ "clod", "prst" };
pub const cmds = [_]Cmdz{ .{ .name = "getz", .argn = 2, .helpz = "tran path", .meth = "GET", .path = "/{clod}/image/upload/{+1}/{+2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "clod" }, .anon = false }, .{ .name = "push", .argn = 1, .helpz = "file", .meth = "POST", .path = "https://api.cloudinary.com/v1_1/{clod}/image/upload", .body = "mult:file:1:upload_preset={prst}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "clod", "prst" }, .anon = false } };

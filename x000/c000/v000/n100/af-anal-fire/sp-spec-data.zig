const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "af-anal-fire";
pub const host = "www.google-analytics.com";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "faid", "" } };
pub const need: []const []const u8 = &.{ "faid" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "clid name", .meth = "POST", .path = "/mp/collect?api_secret={keyv}&firebase_app_id={faid}", .body = "{\"app_instance_id\":\"{1}\",\"events\":[{\"name\":\"{2}\"}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "faid" }, .anon = false }, .{ .name = "chek", .argn = 2, .helpz = "clid name", .meth = "POST", .path = "/debug/mp/collect?api_secret={keyv}&firebase_app_id={faid}", .body = "{\"app_instance_id\":\"{1}\",\"events\":[{\"name\":\"{2}\"}]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "faid" }, .anon = false } };

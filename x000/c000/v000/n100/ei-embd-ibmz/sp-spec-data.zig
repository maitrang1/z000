const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ei-embd-ibmz";
pub const host = "";
pub const auth = "ibmz";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "modl", "ibm/granite-embedding-278m-multilingual" }, .{ "proj", "" } };
pub const need: []const []const u8 = &.{ "proj" };
pub const cmds = [_]Cmdz{ .{ .name = "embd", .argn = 1, .helpz = "text", .meth = "POST", .path = "/ml/v1/text/embeddings?version=2024-05-02", .body = "{\"model_id\":\"{modl}\",\"project_id\":\"{proj}\",\"inputs\":[\"{1}\"]}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "proj" }, .anon = false } };

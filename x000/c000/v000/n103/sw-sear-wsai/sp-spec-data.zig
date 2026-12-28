const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sw-sear-wsai";
pub const host = "api.webscraping.ai";
pub const auth = "urlk";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "askz", .argn = 2, .helpz = "urlz qury", .meth = "GET", .path = "/ai/question?api_key={keyv}&url={1}&question={2}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "page", .argn = 1, .helpz = "urlz", .meth = "GET", .path = "/html?api_key={keyv}&url={1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

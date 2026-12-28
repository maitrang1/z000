const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "dm-docs-mwik";
pub const host = "www.mediawiki.org";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "qury", .meth = "GET", .path = "/w/api.php?action=query&list=search&srsearch={1}&format=json", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false }, .{ .name = "page", .argn = 1, .helpz = "titl", .meth = "GET", .path = "/w/api.php?action=parse&page={1}&prop=wikitext&format=json", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

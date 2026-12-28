const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "bb-book-bnbz";
pub const host = "bnb.data.bl.uk";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "find", .argn = 1, .helpz = "isbn", .meth = "GET", .path = "/sparql?output=json&query=SELECT%20%3Fb%20WHERE%20%7B%3Fb%20%3Chttp%3A%2F%2Fpurl.org%2Fontology%2Fbibo%2Fisbn13%3E%20%22{1}%22%7D", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

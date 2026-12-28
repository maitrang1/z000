const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ti-time-icuz";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "time", .argn = 1, .helpz = "zone", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "node", "-e", "console.log(new Intl.DateTimeFormat(\"en-US\",{dateStyle:\"full\",timeStyle:\"long\",timeZone:process.argv[1]}).format())", "{1}" }, .need = &.{}, .anon = true } };

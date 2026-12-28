const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "rp-rout-pgrt";
pub const host = "";
pub const auth = "envz|PGPASSWORD";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "dbnm", "" } };
pub const need: []const []const u8 = &.{ "dbnm" };
pub const cmds = [_]Cmdz{ .{ .name = "path", .argn = 2, .helpz = "sour dest", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "psql", "-v", "ON_ERROR_STOP=1", "-d", "{dbnm}", "-c", "SELECT * FROM pgr_dijkstra('SELECT id,source,target,cost FROM ways',{1}::bigint,{2}::bigint)" }, .need = &.{ "dbnm" }, .anon = false } };

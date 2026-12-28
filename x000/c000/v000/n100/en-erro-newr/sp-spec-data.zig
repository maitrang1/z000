const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "en-erro-newr";
pub const host = "api.newrelic.com";
pub const auth = "head|api-key";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "acct", "" } };
pub const need: []const []const u8 = &.{ "acct" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/graphql", .body = "{\"query\":\"query($a:Int!,$q:Nrql!){actor{account(id:$a){nrql(query:$q){ results }}}}\",\"variables\":{\"a\":{+acct},\"q\":\"SELECT count(*) FROM TransactionError FACET error.message SINCE 1 day ago\"}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "acct" }, .anon = false } };

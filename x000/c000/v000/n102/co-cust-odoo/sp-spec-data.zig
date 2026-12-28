const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "co-cust-odoo";
pub const host = "";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "dbnm", "" } };
pub const need: []const []const u8 = &.{ "dbnm" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "POST", .path = "/json/2/crm.lead/search_read", .body = "{\"fields\":[\"name\",\"email_from\"],\"limit\":20}", .ctyp = "", .heds = &.{ .{ "x-odoo-database", "{dbnm}" } }, .argv = &.{}, .need = &.{ "dbnm" }, .anon = false } };

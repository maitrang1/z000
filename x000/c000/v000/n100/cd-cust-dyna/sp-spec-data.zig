const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cd-cust-dyna";
pub const host = "";
pub const auth = "clic|https://login.microsoftonline.com/{tent}/oauth2/v2.0/token|https://{envh}/.default";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "tent", "" }, .{ "envh", "" } };
pub const need: []const []const u8 = &.{ "tent", "envh" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "https://{envh}/api/data/v9.2/contacts?$top=10&$select=fullname,emailaddress1", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "tent", "envh" }, .anon = false } };

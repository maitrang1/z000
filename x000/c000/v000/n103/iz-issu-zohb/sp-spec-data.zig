const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "iz-issu-zohb";
pub const host = "projectsapi.zoho.com";
pub const auth = "oath|https://accounts.zoho.com/oauth/v2/token||Zoho-oauthtoken ";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "prtl", "" } };
pub const need: []const []const u8 = &.{ "prtl" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 1, .helpz = "proj", .meth = "GET", .path = "/restapi/portal/{prtl}/projects/{1}/bugs/", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "prtl" }, .anon = false } };

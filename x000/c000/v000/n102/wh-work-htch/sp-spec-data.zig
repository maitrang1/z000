const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "wh-work-htch";
pub const host = "cloud.onhatchet.run";
pub const auth = "bear";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "tnid", "" } };
pub const need: []const []const u8 = &.{ "tnid" };
pub const cmds = [_]Cmdz{ .{ .name = "runz", .argn = 2, .helpz = "name data", .meth = "POST", .path = "/api/v1/stable/tenants/{tnid}/workflow-runs/trigger", .body = "{\"workflowName\":\"{1}\",\"input\":{+2}}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "tnid" }, .anon = false } };

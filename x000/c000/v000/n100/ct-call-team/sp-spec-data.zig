const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ct-call-team";
pub const host = "graph.microsoft.com";
pub const auth = "oath|https://login.microsoftonline.com/{tent}/oauth2/v2.0/token|offline_access OnlineMeetings.ReadWrite";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "tent", "organizations" } };
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "meet", .argn = 1, .helpz = "subj", .meth = "POST", .path = "/v1.0/me/onlineMeetings", .body = "{\"subject\":\"{1}\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

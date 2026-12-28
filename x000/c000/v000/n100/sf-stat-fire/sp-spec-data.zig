const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sf-stat-fire";
pub const host = "firebasehosting.googleapis.com";
pub const auth = "oath|https://oauth2.googleapis.com/token";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "site", "" } };
pub const need: []const []const u8 = &.{ "site" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/v1beta1/sites/{site}/releases?pageSize=10", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "site" }, .anon = false }, .{ .name = "depl", .argn = 0, .helpz = "", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "firebase", "deploy", "--only", "hosting" }, .need = &.{}, .anon = true } };

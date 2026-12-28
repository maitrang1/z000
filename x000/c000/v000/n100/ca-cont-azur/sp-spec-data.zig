const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ca-cont-azur";
pub const host = "management.azure.com";
pub const auth = "clic|https://login.microsoftonline.com/{tent}/oauth2/v2.0/token|https://management.azure.com/.default";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "tent", "" }, .{ "subs", "" } };
pub const need: []const []const u8 = &.{ "tent", "subs" };
pub const cmds = [_]Cmdz{ .{ .name = "list", .argn = 0, .helpz = "", .meth = "GET", .path = "/subscriptions/{subs}/providers/Microsoft.ContainerService/managedClusters?api-version=2024-09-01", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "tent", "subs" }, .anon = false } };

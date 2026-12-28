const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "bf-buil-flat";
pub const host = "flathub.org";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "buld", .argn = 1, .helpz = "mnft", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "flatpak-builder", "--force-clean", "--user", "--install-deps-from=flathub", "build-dir", "{1}" }, .need = &.{}, .anon = true }, .{ .name = "info", .argn = 1, .helpz = "appi", .meth = "GET", .path = "/api/v2/appstream/{1}", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = false } };

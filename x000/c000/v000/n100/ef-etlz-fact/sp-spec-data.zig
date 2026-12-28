const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "ef-etlz-fact";
pub const host = "management.azure.com";
pub const auth = "clic|https://login.microsoftonline.com/{tent}/oauth2/v2.0/token|https://management.azure.com/.default";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "tent", "" }, .{ "subs", "" }, .{ "rgrp", "" }, .{ "fact", "" } };
pub const need: []const []const u8 = &.{ "tent", "subs", "rgrp", "fact" };
pub const cmds = [_]Cmdz{ .{ .name = "runz", .argn = 1, .helpz = "pipe", .meth = "POST", .path = "/subscriptions/{subs}/resourceGroups/{rgrp}/providers/Microsoft.DataFactory/factories/{fact}/pipelines/{1}/createRun?api-version=2018-06-01", .body = "{}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "tent", "subs", "rgrp", "fact" }, .anon = false }, .{ .name = "show", .argn = 1, .helpz = "runi", .meth = "GET", .path = "/subscriptions/{subs}/resourceGroups/{rgrp}/providers/Microsoft.DataFactory/factories/{fact}/pipelineruns/{1}?api-version=2018-06-01", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "tent", "subs", "rgrp", "fact" }, .anon = false } };

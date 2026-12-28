const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "cg-comm-grap";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "embd", .argn = 1, .helpz = "site", .meth = "SAYZ", .path = "<div id=\"graphcomment\"></div>\n<script>window.gc_params={graphcomment_id:\"{+1}\"};(function(){var g=document.createElement(\"script\");g.async=true;g.src=\"https://graphcomment.com/js/integration.js?\"+Math.round(Math.random()*1e8);document.head.appendChild(g);})();</script>", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = true } };

const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "qh-qrco-html";
pub const host = "";
pub const auth = "";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{};
pub const need: []const []const u8 = &.{};
pub const cmds = [_]Cmdz{ .{ .name = "page", .argn = 0, .helpz = "", .meth = "SAYZ", .path = "<!DOCTYPE html>\n<meta charset=\"utf-8\">\n<div id=\"scan\" style=\"max-width:480px\"></div>\n<pre id=\"rslt\"></pre>\n<script src=\"https://unpkg.com/html5-qrcode@2.3.8/html5-qrcode.min.js\"></script>\n<script>new Html5QrcodeScanner(\"scan\",{fps:10,qrbox:250}).render(function(text){document.getElementById(\"rslt\").textContent=text;});</script>", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{}, .anon = true } };

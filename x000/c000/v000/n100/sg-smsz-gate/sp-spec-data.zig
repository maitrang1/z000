const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sg-smsz-gate";
pub const host = "";
pub const auth = "keyf";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "smtp", "" }, .{ "from", "" } };
pub const need: []const []const u8 = &.{ "smtp", "from" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "dest file", .meth = "RUNZ", .path = "", .body = "", .ctyp = "", .heds = &.{}, .argv = &.{ "curl", "--ssl-reqd", "--url", "smtps://{smtp}:465", "--netrc-file", "{keyf}", "--mail-from", "{from}", "--mail-rcpt", "{1}", "--upload-file", "{2}" }, .need = &.{ "smtp", "from" }, .anon = false } };

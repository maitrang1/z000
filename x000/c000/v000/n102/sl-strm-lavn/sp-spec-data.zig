const std = @import("std");
pub const Cmdz = struct { name: []const u8, argn: usize, helpz: []const u8, meth: []const u8, path: []const u8, body: []const u8, ctyp: []const u8, heds: []const [2][]const u8, argv: []const []const u8, need: []const []const u8, anon: bool };
pub const appn = "sl-strm-lavn";
pub const host = "";
pub const auth = "basc";
pub const heds: []const [2][]const u8 = &.{};
pub const vars: []const [2][]const u8 = &.{ .{ "vhst", "" } };
pub const need: []const []const u8 = &.{ "vhst" };
pub const cmds = [_]Cmdz{ .{ .name = "send", .argn = 2, .helpz = "keyz text", .meth = "POST", .path = "/api/exchanges/{vhst}/amq.default/publish", .body = "{\"properties\":{},\"routing_key\":\"{1}\",\"payload\":\"{2}\",\"payload_encoding\":\"string\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "vhst" }, .anon = false }, .{ .name = "recv", .argn = 1, .helpz = "queu", .meth = "POST", .path = "/api/queues/{vhst}/{1}/get", .body = "{\"count\":10,\"ackmode\":\"ack_requeue_false\",\"encoding\":\"auto\"}", .ctyp = "", .heds = &.{}, .argv = &.{}, .need = &.{ "vhst" }, .anon = false } };

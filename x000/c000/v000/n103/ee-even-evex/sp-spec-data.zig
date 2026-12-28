pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ee-even-evex"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ee-even-evex <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "base", "https://api.eventyay.com" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/v1/events", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/vnd.api+json" } }, .pick = "data|id,attributes.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/v1/events", .body = "", .ctyp = "application/json", .heds = &.{ .{ "accept", "application/vnd.api+json" } }, .pick = "" };

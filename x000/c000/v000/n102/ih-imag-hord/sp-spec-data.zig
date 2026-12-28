pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ih-imag-hord"; pub const verb = "draw"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ih-imag-hord <draw|stat> <prompt> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "anon", "0000000000" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://aihorde.net/api/v2/generate/async", .body = "{\"prompt\":\"${1}\",\"params\":{\"n\":1,\"width\":512,\"height\":512}}", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${anon}" } }, .pick = "id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://aihorde.net/api/v2/status/heartbeat", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${anon}" } }, .pick = "" };

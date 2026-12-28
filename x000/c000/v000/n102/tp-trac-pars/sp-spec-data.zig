pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "tp-trac-pars"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "tp-trac-pars <send|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Parseable USER:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:8000" }, .{ "strm", "asms" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "${base}/api/v1/ingest", .body = "[{\"message\":\"${1}\"}]", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "X-P-Stream", "${strm}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/api/v1/logstream", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" }, .{ "X-P-Stream", "${strm}" } }, .pick = "" };

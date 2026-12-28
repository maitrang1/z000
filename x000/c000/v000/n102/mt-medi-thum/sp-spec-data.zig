pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mt-medi-thum"; pub const verb = "draw"; pub const argn: usize = 4; pub const send = false;
pub const usag = "mt-medi-thum <draw|stat> <widt> <high> <link> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:8888" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/unsafe/${n1}x${n2}/${r3}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">4" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/healthcheck", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

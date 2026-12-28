pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lc-lowc-cort"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "lc-lowc-cort <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Corteza access token";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:18080" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/api/compose/namespace/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "response.set|namespaceID,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/api/compose/namespace/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

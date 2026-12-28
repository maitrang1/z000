pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "if-issu-free"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "if-issu-free <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "FreeScout API key";
pub const defs = [_][2][]const u8{ .{ "base", "http://localhost:8080" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "${base}/api/conversations", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-FreeScout-API-Key", "${key}" } }, .pick = "_embedded.conversations|id,subject" };
pub const stat: Call = .{ .meth = .GET, .urlz = "${base}/api/conversations", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-FreeScout-API-Key", "${key}" } }, .pick = "" };

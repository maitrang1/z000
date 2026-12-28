pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gc-gpuz-coca"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "gc-gpuz-coca <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "CoCalc API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://cocalc.ai/legacy/api/v2/projects/get", .body = "{}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://cocalc.ai/legacy/api/v2/projects/get", .body = "{}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basicu}" } }, .pick = "" };

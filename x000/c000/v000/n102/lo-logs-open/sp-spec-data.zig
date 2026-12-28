pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "lo-logs-open"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "lo-logs-open <send|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OpenObserve EMAIL:TOKEN; set orgz";
pub const defs = [_][2][]const u8{ .{ "orgz", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.openobserve.ai/api/${orgz}/default/_json", .body = "[{\"log\":\"${1}\"}]", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.openobserve.ai/api/${orgz}/streams", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };

pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pm-pate-mark"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pm-pate-mark <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Marker API USERNAME:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://markerapi.com/api/v2/trademarks/trademark/${1}/status/active/start/1/username/${usr}/password/${pwd}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "trademarks|wordmark,serialnumber" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://markerapi.com/api/v2/trademarks/trademark/nike/status/active/start/1/username/${usr}/password/${pwd}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

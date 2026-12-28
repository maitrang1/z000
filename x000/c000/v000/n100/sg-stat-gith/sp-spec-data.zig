pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sg-stat-gith"; pub const verb = "stts"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sg-stat-gith <stts|stat> <repo> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GitHub token from github.com/settings/tokens";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.github.com/repos/${r1}/pages", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.github+json" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.github.com/rate_limit", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.github+json" } }, .pick = "" };

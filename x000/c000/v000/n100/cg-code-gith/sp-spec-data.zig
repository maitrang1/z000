pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-code-gith"; pub const verb = "runz"; pub const argn: usize = 3; pub const send = true;
pub const usag = "cg-code-gith <runz|stat> <repo> <flow> <refz> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GitHub token from github.com/settings/tokens";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.github.com/repos/${r1}/actions/workflows/${2}/dispatches", .body = "{\"ref\":\"${3}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.github+json" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.github.com/rate_limit", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" }, .{ "accept", "application/vnd.github+json" } }, .pick = "" };

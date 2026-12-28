pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cg-code-gitg"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = true;
pub const usag = "cg-code-gitg <chek|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "GitGuardian API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.gitguardian.com/v1/scan", .body = "{\"filename\":\"text.txt\",\"document\":\"${1}\"}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "policy_break_count" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.gitguardian.com/v1/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };

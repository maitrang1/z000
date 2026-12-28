pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sr-soci-redd"; pub const verb = "post"; pub const argn: usize = 3; pub const send = true;
pub const usag = "sr-soci-redd <post|stat> <subz> <titl> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Reddit user access token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://oauth.reddit.com/api/submit", .body = "sr=${1}&kind=self&api_type=json&title=${2}&text=${3}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://oauth.reddit.com/api/v1/me", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

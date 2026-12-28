pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sm-soci-mast"; pub const verb = "post"; pub const argn: usize = 1; pub const send = true;
pub const usag = "sm-soci-mast <post|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Mastodon access token";
pub const defs = [_][2][]const u8{ .{ "host", "mastodon.social" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/api/v1/statuses", .body = "status=${1}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "url" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${host}/api/v1/accounts/verify_credentials", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

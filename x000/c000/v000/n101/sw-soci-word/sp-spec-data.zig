pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sw-soci-word"; pub const verb = "post"; pub const argn: usize = 2; pub const send = true;
pub const usag = "sw-soci-word <post|stat> <titl> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "WordPress.com OAuth token; set site";
pub const defs = [_][2][]const u8{ .{ "site", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://public-api.wordpress.com/rest/v1.1/sites/${site}/posts/new", .body = "title=${1}&content=${2}", .ctyp = "application/x-www-form-urlencoded", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "URL" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://public-api.wordpress.com/rest/v1.1/me", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rr-rate-redi"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "rr-rate-redi <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Redis Cloud ACCOUNT_KEY:USER_KEY";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.redislabs.com/v1/fixed/subscriptions", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${usr}" }, .{ "x-api-secret-key", "${pwd}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.redislabs.com/v1/fixed/subscriptions", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${usr}" }, .{ "x-api-secret-key", "${pwd}" } }, .pick = "" };

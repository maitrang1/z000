pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ca-comp-apol"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ca-comp-apol <find|stat> <doma> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Apollo API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.apollo.io/api/v1/organizations/enrich?domain=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "organization.name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.apollo.io/v1/auth/health", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${key}" } }, .pick = "" };

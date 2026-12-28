pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "as-appz-sent"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "as-appz-sent <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Sentry auth token; set orgz";
pub const defs = [_][2][]const u8{ .{ "orgz", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://sentry.io/api/0/organizations/${orgz}/events/?dataset=spans&field=transaction&field=span.duration&query=is_transaction%3Atrue&statsPeriod=24h&per_page=20", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "data|transaction,span.duration" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://sentry.io/api/0/organizations/${orgz}/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

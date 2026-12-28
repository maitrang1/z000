pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ba-bill-adap"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ba-bill-adap <read|stat> <user> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Adapty secret key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.adapty.io/api/v2/server-side-api/profile/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Api-Key ${key}" }, .{ "adapty-customer-user-id", "${1}" } }, .pick = "data.access_levels" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.adapty.io/api/v2/server-side-api/profile/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Api-Key ${key}" }, .{ "adapty-customer-user-id", "stat" } }, .pick = "" };

pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bp-bill-purc"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "bp-bill-purc <read|stat> <user> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Purchasely server API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://s2s.purchasely.io/subscriptions?user_id=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://s2s.purchasely.io/subscriptions?user_id=stat", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

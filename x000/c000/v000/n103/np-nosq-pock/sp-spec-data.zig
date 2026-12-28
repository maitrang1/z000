pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "np-nosq-pock"; pub const verb = "list"; pub const argn: usize = 1; pub const send = false;
pub const usag = "np-nosq-pock <list|stat> <coll> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key; set inst";
pub const defs = [_][2][]const u8{ .{ "inst", "" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://${inst}.pockethost.io/api/collections/${1}/records", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "items" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://${inst}.pockethost.io/api/health", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

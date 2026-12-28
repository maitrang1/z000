pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sls-ship-labe-ship"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "sls-ship-labe-ship <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Shippo test token from goshippo.com";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.goshippo.com/shipments/?results=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "ShippoToken ${key}" } }, .pick = "results|object_id,status" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.goshippo.com/shipments/?results=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "ShippoToken ${key}" } }, .pick = "" };

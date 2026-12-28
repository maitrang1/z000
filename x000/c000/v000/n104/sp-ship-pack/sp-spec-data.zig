pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sp-ship-pack"; pub const verb = "trac"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sp-ship-pack <trac|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Packlink PRO API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.packlink.com/v1/shipments/${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "state" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.packlink.com/v1/clients", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "${key}" } }, .pick = "" };

pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sd-ship-delh"; pub const verb = "trac"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sd-ship-delh <trac|stat> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Delhivery API token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://track.delhivery.com/api/v1/packages/json/?waybill=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "ShipmentData" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://track.delhivery.com/c/api/pin-codes/json/?filter_codes=110001", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token ${key}" } }, .pick = "" };

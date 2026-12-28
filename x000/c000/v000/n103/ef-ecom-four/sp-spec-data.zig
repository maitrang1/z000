pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ef-ecom-four"; pub const verb = "read"; pub const argn: usize = 0; pub const send = false;
pub const usag = "ef-ecom-four <read|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Fourthwall USER:PASSWORD API pair";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.fourthwall.com/open-api/v1.0/shops/current", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.fourthwall.com/open-api/v1.0/shops/current", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Basic ${basic}" } }, .pick = "" };

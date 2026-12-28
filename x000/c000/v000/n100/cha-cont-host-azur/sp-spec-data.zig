pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cha-cont-host-azur"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "cha-cont-host-azur <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Azure access token from az account get-access-token (expires hourly)";
pub const defs = [_][2][]const u8{ .{ "subs", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://management.azure.com/subscriptions/${subs}/providers/Microsoft.App/containerApps?api-version=2024-03-01", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "value|name,location" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://management.azure.com/subscriptions/${subs}?api-version=2022-12-01", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

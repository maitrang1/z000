pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "bo-back-ones"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "bo-back-ones <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OneSignal REST API key; set appi";
pub const defs = [_][2][]const u8{ .{ "appi", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.onesignal.com/notifications?app_id=${appi}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Key ${key}" } }, .pick = "notifications|id,successful" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.onesignal.com/notifications?app_id=${appi}&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Key ${key}" } }, .pick = "" };

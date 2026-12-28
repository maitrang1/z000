pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "no-noti-ones"; pub const verb = "send"; pub const argn: usize = 1; pub const send = true;
pub const usag = "no-noti-ones <send|stat> <text> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OneSignal REST API key; set appi";
pub const defs = [_][2][]const u8{ .{ "appi", "" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.onesignal.com/notifications", .body = "{\"app_id\":\"${appi}\",\"included_segments\":[\"Subscribed Users\"],\"contents\":{\"en\":\"${1}\"}}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Key ${key}" } }, .pick = "id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.onesignal.com/apps/${appi}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Key ${key}" } }, .pick = "" };

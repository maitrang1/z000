pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ns-noti-supr"; pub const verb = "send"; pub const argn: usize = 2; pub const send = true;
pub const usag = "ns-noti-supr <send|stat> <flow> <user> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SuprSend API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://hub.suprsend.com/trigger/", .body = "{\"workflow\":\"${1}\",\"recipients\":[{\"distinct_id\":\"${2}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://hub.suprsend.com/v1/user/stat/", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };

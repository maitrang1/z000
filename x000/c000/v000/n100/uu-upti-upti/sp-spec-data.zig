pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "uu-upti-upti"; pub const verb = "list"; pub const argn: usize = 0; pub const send = false;
pub const usag = "uu-upti-upti <list|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "UptimeRobot read-only API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.uptimerobot.com/v2/getMonitors", .body = "api_key=${key}&format=json", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "monitors|friendly_name,url,status" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.uptimerobot.com/v2/getAccountDetails", .body = "api_key=${key}&format=json", .ctyp = "application/x-www-form-urlencoded", .heds = &.{}, .pick = "account" };

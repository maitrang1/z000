pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ab-airq-bree"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ab-airq-bree <read|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Google Air Quality API key (BreezoMeter successor)";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://airquality.googleapis.com/v1/currentConditions:lookup?key=${key}", .body = "{\"location\":{\"latitude\":${n1},\"longitude\":${n2}}}", .ctyp = "application/json", .heds = &.{}, .pick = "indexes|code,aqi,category" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://airquality.googleapis.com/v1/currentConditions:lookup?key=${key}", .body = "{\"location\":{\"latitude\":37.42,\"longitude\":-122.08}}", .ctyp = "application/json", .heds = &.{}, .pick = "" };

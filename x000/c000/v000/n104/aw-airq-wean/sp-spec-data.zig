pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "aw-airq-wean"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "aw-airq-wean <read|stat> <city> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "WeatherAPI key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.weatherapi.com/v1/current.json?key=${key}&q=${1}&aqi=yes", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "current.air_quality.pm2_5" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.weatherapi.com/v1/current.json?key=${key}&q=Hanoi&aqi=yes", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

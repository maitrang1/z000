pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "aw-airq-weat"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "aw-airq-weat <read|stat> <city> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Weatherbit API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.weatherbit.io/v2.0/current/airquality?city=${1}&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data.0.aqi" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.weatherbit.io/v2.0/current/airquality?city=Hanoi&key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

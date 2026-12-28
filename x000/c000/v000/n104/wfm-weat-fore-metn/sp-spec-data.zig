pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "wfm-weat-fore-metn"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "wfm-weat-fore-metn <read|stat> <lati> <long> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "meteoblue API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://my.meteoblue.com/packages/basic-day?lat=${n1}&lon=${n2}&format=json&apikey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data_day.temperature_max" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://my.meteoblue.com/packages/basic-day?lat=47.56&lon=7.57&format=json&apikey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

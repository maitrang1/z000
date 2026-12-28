pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cf-curr-fred"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cf-curr-fred <read|stat> <seri> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "FRED API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.stlouisfed.org/fred/series/observations?series_id=${1}&api_key=${key}&file_type=json&sort_order=desc&limit=5", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "observations|date,value" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.stlouisfed.org/fred/series?series_id=DEXUSEU&api_key=${key}&file_type=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

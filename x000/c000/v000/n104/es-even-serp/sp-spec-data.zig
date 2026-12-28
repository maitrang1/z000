pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "es-even-serp"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "es-even-serp <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "SerpApi key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://serpapi.com/search.json?engine=google_events&q=${1}&api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "events_results|title,date.start_date" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://serpapi.com/account.json?api_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

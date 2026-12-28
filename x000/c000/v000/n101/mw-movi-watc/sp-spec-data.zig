pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mw-movi-watc"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mw-movi-watc <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Watchmode API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.watchmode.com/v1/search/?apiKey=${key}&search_field=name&search_value=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "title_results|id,name,year" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.watchmode.com/v1/status/?apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

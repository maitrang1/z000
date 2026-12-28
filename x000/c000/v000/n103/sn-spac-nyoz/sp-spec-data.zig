pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sn-spac-nyoz"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sn-spac-nyoz <read|stat> <numb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "N2YO API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.n2yo.com/rest/v1/satellite/tle/${n1}&apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "tle" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.n2yo.com/rest/v1/satellite/tle/25544&apiKey=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };

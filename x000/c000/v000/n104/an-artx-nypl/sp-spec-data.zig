pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "an-artx-nypl"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "an-artx-nypl <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "NYPL Digital Collections token";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.repo.nypl.org/api/v2/items/search?q=${1}&per_page=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token token=${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.repo.nypl.org/api/v2/items/total", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Token token=${key}" } }, .pick = "" };

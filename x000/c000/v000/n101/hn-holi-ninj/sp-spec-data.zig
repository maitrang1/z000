pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hn-holi-ninj"; pub const verb = "list"; pub const argn: usize = 2; pub const send = false;
pub const usag = "hn-holi-ninj <list|stat> <ctry> <year> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "API Ninjas key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.api-ninjas.com/v1/holidays?country=${1}&year=${n2}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "|date,name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.api-ninjas.com/v1/holidays?country=US", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-Api-Key", "${key}" } }, .pick = "" };

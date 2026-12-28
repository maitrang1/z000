pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ck-comp-kvkz"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ck-comp-kvkz <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "KvK test API key from developers.kvk.nl";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.kvk.nl/test/api/v2/zoeken?naam=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" } }, .pick = "resultaten|kvkNummer,naam" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.kvk.nl/test/api/v2/zoeken?naam=test", .body = "", .ctyp = "application/json", .heds = &.{ .{ "apikey", "${key}" } }, .pick = "" };

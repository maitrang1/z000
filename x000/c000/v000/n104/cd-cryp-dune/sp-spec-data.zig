pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cd-cryp-dune"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cd-cryp-dune <read|stat> <quid> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Dune API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.dune.com/api/v1/query/${n1}/results?limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-dune-api-key", "${key}" } }, .pick = "result.rows" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.dune.com/api/v1/query/1/results?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-dune-api-key", "${key}" } }, .pick = "" };

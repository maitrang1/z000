pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cm-cryp-mess"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cm-cryp-mess <quot|stat> <coin> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Messari API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://data.messari.io/api/v1/assets/${1}/metrics/market-data", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-messari-api-key", "${key}" } }, .pick = "data.market_data.price_usd" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://data.messari.io/api/v1/assets/bitcoin/metrics/market-data", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-messari-api-key", "${key}" } }, .pick = "" };

pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cpc-cryp-pric-coin"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cpc-cryp-pric-coin <quot|stat> <symb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "CoinMarketCap API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://pro-api.coinmarketcap.com/v2/cryptocurrency/quotes/latest?symbol=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-CMC_PRO_API_KEY", "${key}" } }, .pick = "data" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://pro-api.coinmarketcap.com/v1/key/info", .body = "", .ctyp = "application/json", .heds = &.{ .{ "X-CMC_PRO_API_KEY", "${key}" } }, .pick = "" };

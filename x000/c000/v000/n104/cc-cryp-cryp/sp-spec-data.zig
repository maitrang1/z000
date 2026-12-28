pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cc-cryp-cryp"; pub const verb = "quot"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cc-cryp-cryp <quot|stat> <coin> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "CryptoCompare key; tier retiring";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://min-api.cryptocompare.com/data/price?fsym=${1}&tsyms=USD", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Apikey ${key}" } }, .pick = "USD" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://min-api.cryptocompare.com/data/price?fsym=BTC&tsyms=USD", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Apikey ${key}" } }, .pick = "" };

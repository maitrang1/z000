pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pc-paym-coiq"; pub const verb = "read"; pub const argn: usize = 0; pub const send = false;
pub const usag = "pc-paym-coiq <read|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "CoinRemitter API_KEY:PASSWORD";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.coinremitter.com/v1/wallet/balance", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${usr}" }, .{ "x-api-password", "${pwd}" } }, .pick = "data.balance" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.coinremitter.com/v1/wallet/balance", .body = "", .ctyp = "application/json", .heds = &.{ .{ "x-api-key", "${usr}" }, .{ "x-api-password", "${pwd}" } }, .pick = "" };

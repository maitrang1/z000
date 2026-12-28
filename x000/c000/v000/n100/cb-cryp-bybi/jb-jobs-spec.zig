const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-cryp-bybi"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.bybit.com/v5/market/time", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "symb", .argn = 1, .urlz = "https://api.bybit.com/v5/market/tickers?category=spot&symbol={{1}}", .pick = "result.list[]" }, .{ .name = "klin", .meth = .get, .help = "symb minz", .argn = 2, .urlz = "https://api.bybit.com/v5/market/kline?category=spot&symbol={{1}}&interval={{2}}&limit=50", .pick = "result.list[]" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ck-cryp-kuco"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.kucoin.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/timestamp", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "pair", .argn = 1, .urlz = "https://{{c.host}}/api/v1/market/orderbook/level1?symbol={{1}}", .pick = "data.price" }, .{ .name = "dayz", .meth = .get, .help = "pair", .argn = 1, .urlz = "https://{{c.host}}/api/v1/market/stats?symbol={{1}}", .pick = "data" } };

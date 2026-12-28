const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-stok-schw"; pub const hint = " - put a Schwab OAuth access token (30 min) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.schwabapi.com/marketdata/v1/markets?markets=equity", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "symb", .argn = 1, .urlz = "https://api.schwabapi.com/marketdata/v1/quotes?symbols={{1}}" }, .{ .name = "hist", .meth = .get, .help = "symb", .argn = 1, .urlz = "https://api.schwabapi.com/marketdata/v1/pricehistory?symbol={{1}}" } };

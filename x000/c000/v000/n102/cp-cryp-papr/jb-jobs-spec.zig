const reqs = @import("rq-reqs-make.zig"); pub const name = "cp-cryp-papr"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.coinpaprika.com/v1/global", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.coinpaprika.com/v1/tickers/{{1}}", .pick = "quotes.USD" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.coinpaprika.com/v1/search?q={{1}}", .pick = "currencies[]" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "st-stok-tiin"; pub const hint = " - put the Tiingo API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.tiingo.com/api/test", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "tick", .argn = 1, .urlz = "https://api.tiingo.com/tiingo/daily/{{1}}/prices" }, .{ .name = "meta", .meth = .get, .help = "tick", .argn = 1, .urlz = "https://api.tiingo.com/tiingo/daily/{{1}}" } };

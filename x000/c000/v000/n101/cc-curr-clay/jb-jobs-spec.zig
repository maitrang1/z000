const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-curr-clay"; pub const hint = " - put the currencylayer access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.currencylayer.com/list?access_key={{k}}", .say = "up" }, .{ .name = "rate", .meth = .get, .help = "symb", .argn = 1, .urlz = "https://api.currencylayer.com/live?access_key={{k}}&currencies={{1}}", .pick = "quotes" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-curr-fixe"; pub const hint = " - put a Fixer access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "data.fixer.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/symbols?access_key={{k}}", .say = "up" }, .{ .name = "rate", .meth = .get, .help = "symbols", .argn = 1, .urlz = "https://{{c.host}}/api/latest?access_key={{k}}&symbols={{1}}", .pick = "rates" }, .{ .name = "hist", .meth = .get, .help = "date symbols", .argn = 2, .urlz = "https://{{c.host}}/api/{{1}}?access_key={{k}}&symbols={{2}}", .pick = "rates" } };

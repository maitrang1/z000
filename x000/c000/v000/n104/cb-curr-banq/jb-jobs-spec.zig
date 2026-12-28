const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-curr-banq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "boi.org.il" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/PublicApi/GetExchangeRate?key=USD", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/PublicApi/GetExchangeRates", .pick = "exchangeRates" }, .{ .name = "rate", .meth = .get, .help = "curr", .argn = 1, .urlz = "https://{{c.host}}/PublicApi/GetExchangeRate?key={{1}}" } };

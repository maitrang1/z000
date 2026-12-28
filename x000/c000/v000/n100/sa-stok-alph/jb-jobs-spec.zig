const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-stok-alph"; pub const hint = " - put a free API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.alphavantage.co" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/query?function=MARKET_STATUS&apikey={{k}}", .say = "up" }, .{ .name = "quot", .meth = .get, .help = "symbol", .argn = 1, .urlz = "https://{{c.host}}/query?function=GLOBAL_QUOTE&symbol={{1}}&apikey={{k}}" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/query?function=SYMBOL_SEARCH&keywords={{1}}&apikey={{k}}" } };

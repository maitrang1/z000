const reqs = @import("rq-reqs-make.zig"); pub const name = "bd-book-dpla"; pub const hint = " - put the DPLA API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.dp.la/v2/items?page_size=1&api_key={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.dp.la/v2/items?q={{1}}&page_size=20&api_key={{k}}", .pick = "docs[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.dp.la/v2/items/{{1}}?api_key={{k}}" } };

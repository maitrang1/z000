const reqs = @import("rq-reqs-make.zig"); pub const name = "ng-news-gnew"; pub const hint = " - put the GNews API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://gnews.io/api/v4/top-headlines?max=1&apikey={{k}}", .say = "up" }, .{ .name = "topz", .meth = .get, .help = "lang", .argn = 1, .urlz = "https://gnews.io/api/v4/top-headlines?lang={{1}}&apikey={{k}}", .pick = "articles[]" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://gnews.io/api/v4/search?q={{1}}&apikey={{k}}", .pick = "articles[]" } };

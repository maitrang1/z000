const reqs = @import("rq-reqs-make.zig"); pub const name = "qq-quot-qtsc"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://quotes.toscrape.com/", .say = "up" }, .{ .name = "page", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://quotes.toscrape.com/page/{{1}}/" }, .{ .name = "tags", .meth = .get, .help = "word", .argn = 1, .urlz = "https://quotes.toscrape.com/tag/{{1}}/" } };

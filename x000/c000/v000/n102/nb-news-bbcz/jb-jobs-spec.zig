const reqs = @import("rq-reqs-make.zig"); pub const name = "nb-news-bbcz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://feeds.bbci.co.uk/news/rss.xml", .say = "up" }, .{ .name = "topz", .meth = .get, .urlz = "https://feeds.bbci.co.uk/news/rss.xml" }, .{ .name = "sect", .meth = .get, .help = "name", .argn = 1, .urlz = "https://feeds.bbci.co.uk/news/{{1}}/rss.xml" } };

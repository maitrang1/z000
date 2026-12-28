const reqs = @import("rq-reqs-make.zig"); pub const name = "bo-book-oape"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://library.oapen.org/rest/search?query=water&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://library.oapen.org/rest/search?query={{1}}&limit=20&expand=metadata" } };

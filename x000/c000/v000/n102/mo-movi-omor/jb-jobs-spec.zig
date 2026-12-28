const reqs = @import("rq-reqs-make.zig"); pub const name = "mo-movi-omor"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.omdb.org/", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://www.omdb.org/en/us/search?search%5Btext%5D={{1}}" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://www.omdb.org/en/us/movie/{{1}}" } };

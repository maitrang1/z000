const reqs = @import("rq-reqs-make.zig"); pub const name = "gg-govt-gouv"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.data.gouv.fr/api/1/site/", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://www.data.gouv.fr/api/1/datasets/?q={{1}}&page_size=20", .pick = "data[].title" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://www.data.gouv.fr/api/1/datasets/{{1}}/" } };

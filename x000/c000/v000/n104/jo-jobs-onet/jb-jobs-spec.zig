const reqs = @import("rq-reqs-make.zig"); pub const name = "jo-jobs-onet"; pub const hint = " - put the O*NET API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-Key", "{{k}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api-v2.onetcenter.org/about/", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api-v2.onetcenter.org/online/search?keyword={{1}}" }, .{ .name = "info", .meth = .get, .help = "code", .argn = 1, .urlz = "https://api-v2.onetcenter.org/online/occupations/{{1}}/" } };

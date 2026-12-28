const reqs = @import("rq-reqs-make.zig"); pub const name = "cr-code-repo"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://repology.org/api/v1/project/zig", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://repology.org/api/v1/project/{{1}}" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://repology.org/api/v1/projects/?search={{1}}" } };

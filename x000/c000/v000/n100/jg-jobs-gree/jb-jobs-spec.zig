const reqs = @import("rq-reqs-make.zig"); pub const name = "jg-jobs-gree"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://boards-api.greenhouse.io/v1/boards/greenhouse", .say = "up" }, .{ .name = "list", .meth = .get, .help = "comp", .argn = 1, .urlz = "https://boards-api.greenhouse.io/v1/boards/{{1}}/jobs", .pick = "jobs[]" }, .{ .name = "getz", .meth = .get, .help = "comp iden", .argn = 2, .urlz = "https://boards-api.greenhouse.io/v1/boards/{{1}}/jobs/{{2}}" } };

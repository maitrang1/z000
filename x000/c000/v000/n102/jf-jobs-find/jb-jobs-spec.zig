const reqs = @import("rq-reqs-make.zig"); pub const name = "jf-jobs-find"; pub const hint = " - put the Findwork API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://findwork.dev/api/jobs/?limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://findwork.dev/api/jobs/?search={{1}}", .pick = "results[]" } };

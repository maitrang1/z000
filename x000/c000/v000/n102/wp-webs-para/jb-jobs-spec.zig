const reqs = @import("rq-reqs-make.zig"); pub const name = "wp-webs-para"; pub const hint = " - put the Parallel API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.parallel.ai/", .say = "up" }, .{ .name = "find", .meth = .post, .help = "quer", .argn = 1, .urlz = "https://api.parallel.ai/v1beta/search", .body = "{\"objective\":\"{{1}}\",\"max_results\":10}", .kind = .json, .pick = "results[]" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ja-jobs-ashb"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.ashbyhq.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/posting-api/job-board/ashby", .say = "up" }, .{ .name = "list", .meth = .get, .help = "comp", .argn = 1, .urlz = "https://{{c.host}}/posting-api/job-board/{{1}}", .pick = "jobs" } };

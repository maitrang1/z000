const reqs = @import("rq-reqs-make.zig"); pub const name = "jm-jobs-mycf"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.mycareersfuture.gov.sg" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v2/jobs?search={{1}}&limit=10", .pick = "results[].title" }, .{ .name = "getz", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/v2/jobs/{{1}}" } };

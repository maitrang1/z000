const reqs = @import("rq-reqs-make.zig"); pub const name = "rt-rout-tmfd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/q/health", .say = "up" }, .{ .name = "demo", .meth = .get, .urlz = "https://{{c.hosn}}/demo-data" }, .{ .name = "solv", .meth = .post, .help = "problem-json", .argn = 1, .urlz = "https://{{c.hosn}}/route-plans", .body = "{{j1}}", .kind = .json, .live = true }, .{ .name = "getz", .meth = .get, .help = "job-id", .argn = 1, .urlz = "https://{{c.hosn}}/route-plans/{{1}}" } };

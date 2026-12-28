const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cdnz-stat"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cdn.statically.io" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/gh/twbs/bootstrap/v5.3.0/package.json", .say = "up" }, .{ .name = "down", .meth = .get, .help = "user repo ref path out-file", .argn = 5, .urlz = "https://{{c.host}}/gh/{{1}}/{{2}}/{{3}}/{{p4}}", .save = 5 } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "sm-scre-mshz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "s.wordpress.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/mshots/v1/https%3A%2F%2Fexample.com?w=100", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "url out-file", .argn = 2, .urlz = "https://{{c.host}}/mshots/v1/{{1}}?w=1280", .save = 2 } };

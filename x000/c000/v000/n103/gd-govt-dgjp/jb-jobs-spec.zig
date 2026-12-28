const reqs = @import("rq-reqs-make.zig"); pub const name = "gd-govt-dgjp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "data.e-gov.go.jp" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/data/api/3/action/status_show", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/data/api/3/action/package_search?rows=20&q={{1}}", .pick = "result.results[].title" } };

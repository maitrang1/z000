const reqs = @import("rq-reqs-make.zig"); pub const name = "wm-webs-marg"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.marginalia.nu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/public/search/test?count=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/public/search/{{1}}?count=20", .pick = "results[].url" } };

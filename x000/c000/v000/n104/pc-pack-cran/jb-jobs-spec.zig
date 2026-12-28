const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-pack-cran"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "crandb.r-pkg.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/jsonlite", .say = "up" }, .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/{{1}}" }, .{ .name = "vers", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/{{1}}/all" } };

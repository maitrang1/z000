const reqs = @import("rq-reqs-make.zig"); pub const name = "se-spac-exop"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://exoplanetarchive.ipac.caltech.edu/TAP/sync?query=select+top+1+pl_name+from+ps&format=json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://exoplanetarchive.ipac.caltech.edu/TAP/sync?query={{1}}&format=json" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://exoplanetarchive.ipac.caltech.edu/TAP/sync?query=select+*+from+pscomppars+where+pl_name%3D%27{{1}}%27&format=json" } };

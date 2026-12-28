const reqs = @import("rq-reqs-make.zig"); pub const name = "em-econ-mosp"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.mospi.gov.in/", .say = "up" }, .{ .name = "cpiz", .meth = .get, .help = "year", .argn = 1, .urlz = "https://api.mospi.gov.in/api/cpi/getCPIIndex?base_year=2012&series=Current&year={{1}}&Format=JSON" } };

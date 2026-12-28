const reqs = @import("rq-reqs-make.zig"); pub const name = "sn-scie-nist"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://webbook.nist.gov/chemistry/", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://webbook.nist.gov/cgi/cbook.cgi?Name={{1}}&Units=SI" }, .{ .name = "casz", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://webbook.nist.gov/cgi/cbook.cgi?ID={{1}}&Units=SI" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "cr-curr-rese"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.rba.gov.au/statistics/tables/csv/f11.1-data.csv", .say = "up" }, .{ .name = "rate", .meth = .get, .urlz = "https://www.rba.gov.au/statistics/tables/csv/f11.1-data.csv" }, .{ .name = "getz", .meth = .get, .help = "out.", .argn = 1, .urlz = "https://www.rba.gov.au/statistics/tables/csv/f11.1-data.csv", .save = 1 } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ar-anml-rept"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "http://www.reptile-database.org/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "gens spec", .argn = 2, .urlz = "http://reptile-database.reptarium.cz/species?genus={{1}}&species={{2}}" } };

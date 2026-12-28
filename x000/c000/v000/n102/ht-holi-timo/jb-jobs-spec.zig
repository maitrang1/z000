const reqs = @import("rq-reqs-make.zig"); pub const name = "ht-holi-timo"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://timor.tech/api/holiday/info", .say = "up" }, .{ .name = "info", .meth = .get, .help = "date", .argn = 1, .urlz = "https://timor.tech/api/holiday/info/{{1}}" }, .{ .name = "year", .meth = .get, .help = "year", .argn = 1, .urlz = "https://timor.tech/api/holiday/year/{{1}}" } };

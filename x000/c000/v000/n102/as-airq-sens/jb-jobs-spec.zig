const reqs = @import("rq-reqs-make.zig"); pub const name = "as-airq-sens"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.sensor.community/airrohr/v1/sensor/1/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://data.sensor.community/airrohr/v1/sensor/{{1}}/" }, .{ .name = "near", .meth = .get, .help = "latt long", .argn = 2, .urlz = "https://data.sensor.community/airrohr/v1/filter/area={{1}},{{2}},5" } };

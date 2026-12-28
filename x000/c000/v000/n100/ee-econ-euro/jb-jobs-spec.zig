const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-econ-euro"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ec.europa.eu" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/eurostat/api/dissemination/statistics/1.0/data/tps00001?geo=FR&lastTimePeriod=1", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "dataset geo", .argn = 2, .urlz = "https://{{c.host}}/eurostat/api/dissemination/statistics/1.0/data/{{1}}?geo={{2}}&lastTimePeriod=5", .pick = "value" }, .{ .name = "full", .meth = .get, .help = "dataset geo", .argn = 2, .urlz = "https://{{c.host}}/eurostat/api/dissemination/statistics/1.0/data/{{1}}?geo={{2}}&lastTimePeriod=5" } };

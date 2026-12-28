const reqs = @import("rq-reqs-make.zig"); pub const name = "am-airq-meto"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://air-quality-api.open-meteo.com/v1/air-quality?latitude=0&longitude=0&current=pm2_5", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "latt long", .argn = 2, .urlz = "https://air-quality-api.open-meteo.com/v1/air-quality?latitude={{1}}&longitude={{2}}&current=pm10,pm2_5,us_aqi", .pick = "current" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "to-time-open"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.open-meteo.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/forecast?latitude=51.5&longitude=-0.1&timezone=auto", .say = "up" }, .{ .name = "zone", .meth = .get, .help = "lat lon", .argn = 2, .urlz = "https://{{c.host}}/v1/forecast?latitude={{1}}&longitude={{2}}&timezone=auto", .pick = "timezone" } };

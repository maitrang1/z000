const reqs = @import("rq-reqs-make.zig"); pub const name = "wa-weat-appl"; pub const hint = " - put a signed WeatherKit developer JWT in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "weatherkit.apple.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/availability/21.03/105.85?country=VN", .say = "up" }, .{ .name = "fore", .meth = .get, .help = "lati long", .argn = 2, .urlz = "https://{{c.host}}/api/v1/weather/en/{{1}}/{{2}}?dataSets=currentWeather,forecastDaily&timezone=UTC" } };

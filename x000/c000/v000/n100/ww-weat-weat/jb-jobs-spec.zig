const reqs = @import("rq-reqs-make.zig"); pub const name = "ww-weat-weat"; pub const hint = " - put a WeatherAPI key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.weatherapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/current.json?key={{k}}&q=London", .say = "up" }, .{ .name = "nowz", .meth = .get, .help = "place", .argn = 1, .urlz = "https://{{c.host}}/v1/current.json?key={{k}}&q={{1}}", .pick = "current" }, .{ .name = "fore", .meth = .get, .help = "place", .argn = 1, .urlz = "https://{{c.host}}/v1/forecast.json?key={{k}}&q={{1}}&days=3", .pick = "forecast.forecastday[].day" } };

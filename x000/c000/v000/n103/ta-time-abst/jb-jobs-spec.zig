const reqs = @import("rq-reqs-make.zig"); pub const name = "ta-time-abst"; pub const hint = " - put an Abstract time zone API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "timezone.abstractapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/current_time?api_key={{k}}&location=London", .say = "up" }, .{ .name = "zone", .meth = .get, .help = "place", .argn = 1, .urlz = "https://{{c.host}}/v1/current_time?api_key={{k}}&location={{1}}", .pick = "timezone_location" } };

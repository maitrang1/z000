const reqs = @import("rq-reqs-make.zig"); pub const name = "tg-time-gtzn"; pub const hint = " - put a Google Maps Platform API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "maps.googleapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/maps/api/timezone/json?location=21,105.8&timestamp={{now}}&key={{k}}", .say = "up" }, .{ .name = "zone", .meth = .get, .help = "lati long", .argn = 2, .urlz = "https://{{c.host}}/maps/api/timezone/json?location={{1}},{{2}}&timestamp={{now}}&key={{k}}", .pick = "timeZoneId" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "sn-spac-nasa"; pub const hint = " - put an api.nasa.gov key (or DEMO_KEY) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.nasa.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/planetary/apod?api_key={{k}}", .say = "up" }, .{ .name = "apod", .meth = .get, .urlz = "https://{{c.host}}/planetary/apod?api_key={{k}}" }, .{ .name = "neos", .meth = .get, .help = "date", .argn = 1, .urlz = "https://{{c.host}}/neo/rest/v1/feed?start_date={{1}}&end_date={{1}}&api_key={{k}}", .pick = "near_earth_objects" } };

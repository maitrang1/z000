const reqs = @import("rq-reqs-make.zig"); pub const name = "ra-rout-azur"; pub const hint = " - put an Azure Maps subscription key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "atlas.microsoft.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "subscription-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/route/directions/json?api-version=1.0&query=51.5,-0.1:51.51,-0.12", .say = "up" }, .{ .name = "rout", .meth = .get, .help = "from-latlon to-latlon", .argn = 2, .urlz = "https://{{c.host}}/route/directions/json?api-version=1.0&query={{p1}}:{{p2}}", .pick = "routes[].summary" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "rj-rout-jawg"; pub const hint = " - put a Jawg access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.jawg.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/routing/route/v1/walking/2.35,48.85;2.36,48.86?access-token={{k}}", .say = "up" }, .{ .name = "rout", .meth = .get, .help = "from dest", .argn = 2, .urlz = "https://{{c.host}}/routing/route/v1/car/{{p1}};{{p2}}?access-token={{k}}", .pick = "routes" } };

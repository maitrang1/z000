const reqs = @import("rq-reqs-make.zig"); pub const name = "so-scre-opgr"; pub const hint = " - put an OpenGraph.io app id in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "opengraph.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "tags", .meth = .get, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/api/1.1/site/{{1}}?app_id={{k}}" }, .{ .name = "shot", .meth = .get, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/api/1.1/screenshot/{{1}}?app_id={{k}}", .live = true } };

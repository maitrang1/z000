const reqs = @import("rq-reqs-make.zig"); pub const name = "pn-plat-netl"; pub const hint = " - put a Netlify personal access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.netlify.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/user", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/sites" }, .{ .name = "runz", .meth = .post, .help = "site", .argn = 1, .urlz = "https://{{c.host}}/api/v1/sites/{{1}}/builds", .live = true } };

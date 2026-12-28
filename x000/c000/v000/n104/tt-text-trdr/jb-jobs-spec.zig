const reqs = @import("rq-reqs-make.zig"); pub const name = "tt-text-trdr"; pub const hint = " - put a Traduora access token from /api/v1/auth/token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/projects", .say = "up" }, .{ .name = "dump", .meth = .get, .help = "proj locale out", .argn = 3, .urlz = "https://{{c.host}}/api/v1/projects/{{1}}/exports?locale={{2}}&format=jsonflat", .save = 3 } };

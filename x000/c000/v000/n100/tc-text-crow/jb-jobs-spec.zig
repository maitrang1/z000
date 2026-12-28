const reqs = @import("rq-reqs-make.zig"); pub const name = "tc-text-crow"; pub const hint = " - put a personal access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.crowdin.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/user", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/projects", .pick = "data[].data.id" }, .{ .name = "prog", .meth = .get, .help = "project", .argn = 1, .urlz = "https://{{c.host}}/api/v2/projects/{{1}}/languages/progress", .pick = "data[].data" } };

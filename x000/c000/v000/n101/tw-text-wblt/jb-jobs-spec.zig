const reqs = @import("rq-reqs-make.zig"); pub const name = "tw-text-wblt"; pub const hint = " - put a Weblate API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "localhost" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/projects/", .pick = "results[].slug" }, .{ .name = "getz", .meth = .get, .help = "proj", .argn = 1, .urlz = "https://{{c.host}}/api/projects/{{1}}/statistics/" } };

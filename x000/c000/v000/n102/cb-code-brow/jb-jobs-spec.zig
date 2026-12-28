const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-code-brow"; pub const hint = " - put the BrowserStack user and access key as USER:KEY in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.browserstack.com/automate/plan.json", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.browserstack.com/automate/builds.json" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.browserstack.com/automate/builds/{{1}}/sessions.json" } };

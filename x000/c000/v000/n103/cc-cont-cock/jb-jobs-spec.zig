const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-cont-cock"; pub const hint = " - put a Cockpit API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/api/system/healthcheck", .say = "up" }, .{ .name = "list", .meth = .get, .help = "model", .argn = 1, .urlz = "https://{{c.hosn}}/api/content/items/{{1}}" } };

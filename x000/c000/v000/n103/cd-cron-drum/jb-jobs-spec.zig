const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-cron-drum"; pub const hint = " - put the ping id in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "ping", .meth = .get, .urlz = "https://{{c.host}}/ping/{{k}}", .live = true } };

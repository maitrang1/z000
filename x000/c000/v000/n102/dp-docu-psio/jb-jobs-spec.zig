const reqs = @import("rq-reqs-make.zig"); pub const name = "dp-docu-psio"; pub const hint = " - put the Parsio API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.parsio.io/mailboxes", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.parsio.io/mailboxes" }, .{ .name = "docs", .meth = .get, .help = "inbx", .argn = 1, .urlz = "https://api.parsio.io/mailboxes/{{1}}/docs" } };

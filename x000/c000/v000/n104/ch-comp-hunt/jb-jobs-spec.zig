const reqs = @import("rq-reqs-make.zig"); pub const name = "ch-comp-hunt"; pub const hint = " - put a Hunter API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.hunter.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/account", .say = "up" }, .{ .name = "doma", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v2/domain-search?domain={{1}}&limit=10", .pick = "data" }, .{ .name = "chek", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/v2/email-verifier?email={{1}}", .pick = "data" } };

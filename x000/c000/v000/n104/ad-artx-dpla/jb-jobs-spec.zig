const reqs = @import("rq-reqs-make.zig"); pub const name = "ad-artx-dpla"; pub const hint = " - put a DPLA API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.dp.la" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/items?page_size=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v2/items?q={{1}}&page_size=10", .pick = "docs" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v2/items/{{1}}", .pick = "docs" } };

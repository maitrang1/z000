const reqs = @import("rq-reqs-make.zig"); pub const name = "at-artx-trov"; pub const hint = " - put a Trove API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.trove.nla.gov.au" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-KEY", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v3/result?q={{1}}&category=image&encoding=json" }, .{ .name = "work", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/v3/work/{{1}}?encoding=json" } };

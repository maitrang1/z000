const reqs = @import("rq-reqs-make.zig"); pub const name = "bc-bots-crow"; pub const hint = " - put a CrowdSec CTI API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "cti.api.crowdsec.net" }, .{ "hosa", "admin.api.crowdsec.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/smoke/1.1.1.1", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/v2/smoke/{{1}}" } };

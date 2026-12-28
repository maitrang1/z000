const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-malw-spam"; pub const hint = " - put a Spamhaus Intelligence API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.spamhaus.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/intel/v1/byobject/cidr/XBL/listed/lookup/127.0.0.2", .say = "up" }, .{ .name = "look", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/api/intel/v1/byobject/cidr/ALL/listed/history/{{1}}?limit=10" } };

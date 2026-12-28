const reqs = @import("rq-reqs-make.zig"); pub const name = "tt-trns-tran"; pub const hint = " - put a Transitland API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "transit.land" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/rest/operators?limit=1", .say = "up" }, .{ .name = "stop", .meth = .get, .help = "lati long", .argn = 2, .urlz = "https://{{c.host}}/api/v2/rest/stops?lat={{1}}&lon={{2}}&radius=500" }, .{ .name = "rout", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/v2/rest/routes?search={{1}}&limit=10" } };

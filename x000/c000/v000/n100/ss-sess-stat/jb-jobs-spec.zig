const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-sess-stat"; pub const hint = " - put a Statsig console API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "statsigapi.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "statsig-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/console/v1/gates?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/console/v1/events", .pick = "data[].name" }, .{ .name = "getz", .meth = .get, .help = "event", .argn = 1, .urlz = "https://{{c.host}}/console/v1/events/{{1}}" } };

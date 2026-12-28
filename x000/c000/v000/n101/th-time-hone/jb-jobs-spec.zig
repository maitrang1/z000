const reqs = @import("rq-reqs-make.zig"); pub const name = "th-time-hone"; pub const hint = " - put a Honeycomb ingest or configuration key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.honeycomb.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-honeycomb-team", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/1/auth", .say = "up" }, .{ .name = "push", .meth = .post, .help = "sets json", .argn = 2, .urlz = "https://{{c.host}}/1/events/{{1}}", .body = "{{j2}}", .kind = .json, .say = "sent", .live = true } };

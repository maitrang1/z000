const reqs = @import("rq-reqs-make.zig"); pub const name = "tm-trac-midd"; pub const hint = " - put the Middleware ingestion key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "path", .argn = 1, .urlz = "https://{{c.host}}:443/v1/traces", .body = "1", .kind = .file, .say = "sent", .live = true } };

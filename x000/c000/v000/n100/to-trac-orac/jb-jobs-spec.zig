const reqs = @import("rq-reqs-make.zig"); pub const name = "to-trac-orac"; pub const hint = " - put the APM private data key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "dataKey {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/20200101/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/20200101/observations/private-span?dataFormat=zipkin&dataFormatVersion=2", .body = "1", .kind = .file, .say = "sent", .live = true } };

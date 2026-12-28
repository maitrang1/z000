const reqs = @import("rq-reqs-make.zig"); pub const name = "cu-cron-ufyz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "uptimeify.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "beat", .meth = .get, .help = "tokn", .argn = 1, .urlz = "https://{{c.host}}/api/heartbeat/{{1}}", .say = "sent", .live = true } };

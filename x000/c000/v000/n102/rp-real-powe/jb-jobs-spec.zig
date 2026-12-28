const reqs = @import("rq-reqs-make.zig"); pub const name = "rp-real-powe"; pub const hint = " - put a PowerSync client JWT in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/probes/liveness", .say = "up" }, .{ .name = "pull", .meth = .get, .urlz = "https://{{c.host}}/write-checkpoint2.json" } };

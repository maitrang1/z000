const reqs = @import("rq-reqs-make.zig"); pub const name = "lg-lang-graf"; pub const hint = " - put instance_id:token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/api/search?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/api/search?limit=20", .pick = "traces[]" }, .{ .name = "getz", .meth = .get, .help = "trace-iden", .argn = 1, .urlz = "https://{{c.hosn}}/api/traces/{{1}}" } };

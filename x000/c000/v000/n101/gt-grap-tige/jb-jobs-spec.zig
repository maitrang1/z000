const reqs = @import("rq-reqs-make.zig"); pub const name = "gt-grap-tige"; pub const hint = " - put a TigerGraph REST++ token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "grap", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/restpp/echo", .say = "up" }, .{ .name = "gsql", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://{{c.hosn}}/restpp/query/{{c.grap}}/{{1}}" }, .{ .name = "vert", .meth = .get, .help = "type", .argn = 1, .urlz = "https://{{c.hosn}}/restpp/graph/{{c.grap}}/vertices/{{1}}?limit=20" } };

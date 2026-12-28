const reqs = @import("rq-reqs-make.zig"); pub const name = "ns-nosq-surr"; pub const hint = " - put user:password of a SurrealDB user in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "spac", "main" }, .{ "dbsz", "main" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" }, .{ "accept", "application/json" }, .{ "surreal-ns", "{{c.spac}}" }, .{ "surreal-db", "{{c.dbsz}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/version", .say = "up" }, .{ .name = "find", .meth = .post, .help = "surql", .argn = 1, .urlz = "https://{{c.host}}/sql", .body = "{{1}}", .kind = .text, .live = true } };

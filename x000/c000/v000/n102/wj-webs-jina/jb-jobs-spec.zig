const reqs = @import("rq-reqs-make.zig"); pub const name = "wj-webs-jina"; pub const hint = " - put the Jina API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://r.jina.ai/https://example.com", .say = "up" }, .{ .name = "read", .meth = .get, .help = "link", .argn = 1, .urlz = "https://r.jina.ai/{{p1}}" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://s.jina.ai/?q={{1}}" } };

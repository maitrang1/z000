const reqs = @import("rq-reqs-make.zig"); pub const name = "dj-docu-jina"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "r.jina.ai" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/https://example.com", .say = "up" }, .{ .name = "read", .meth = .get, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/{{p1}}" } };

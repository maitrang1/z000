const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-code-soft"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "archive.softwareheritage.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/1/ping/", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/api/1/origin/search/{{1}}/?limit=10" }, .{ .name = "hash", .meth = .get, .help = "sha1", .argn = 1, .urlz = "https://{{c.host}}/api/1/content/sha1_git:{{1}}/" } };

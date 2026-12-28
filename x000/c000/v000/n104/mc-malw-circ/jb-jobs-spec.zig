const reqs = @import("rq-reqs-make.zig"); pub const name = "mc-malw-circ"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "hashlookup.circl.lu" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/info", .say = "up" }, .{ .name = "sha2", .meth = .get, .help = "hash", .argn = 1, .urlz = "https://{{c.host}}/lookup/sha256/{{1}}" }, .{ .name = "sha1", .meth = .get, .help = "hash", .argn = 1, .urlz = "https://{{c.host}}/lookup/sha1/{{1}}" }, .{ .name = "md5z", .meth = .get, .help = "hash", .argn = 1, .urlz = "https://{{c.host}}/lookup/md5/{{1}}" } };

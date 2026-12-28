const reqs = @import("rq-reqs-make.zig"); pub const name = "aa-anim-anim"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "cdn.animenewsnetwork.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/encyclopedia/reports.xml?id=155&nlist=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/encyclopedia/api.xml?title=~{{1}}" }, .{ .name = "info", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/encyclopedia/api.xml?anime={{1}}" } };

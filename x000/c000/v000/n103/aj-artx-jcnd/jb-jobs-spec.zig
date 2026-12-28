const reqs = @import("rq-reqs-make.zig"); pub const name = "aj-artx-jcnd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "data.culture.gouv.fr" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/explore/v2.1/catalog/datasets/base-joconde-extrait/records?limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/api/explore/v2.1/catalog/datasets/base-joconde-extrait/records?limit=20&where=%22{{1}}%22", .pick = "results[]" } };

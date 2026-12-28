const reqs = @import("rq-reqs-make.zig"); pub const name = "wh-webs-hack"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://hn.algolia.com/api/v1/search?query=zig&hitsPerPage=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://hn.algolia.com/api/v1/search?query={{1}}&hitsPerPage=20", .pick = "hits[]" } };

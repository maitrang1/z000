const reqs = @import("rq-reqs-make.zig"); pub const name = "pm-pack-mave"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://search.maven.org/solrsearch/select?q=g:junit&rows=1&wt=json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://search.maven.org/solrsearch/select?q={{1}}&rows=20&wt=json", .pick = "response.docs[].id" }, .{ .name = "vers", .meth = .get, .help = "grup name", .argn = 2, .urlz = "https://search.maven.org/solrsearch/select?q=g:{{1}}+AND+a:{{2}}&core=gav&rows=20&wt=json", .pick = "response.docs[].v" } };

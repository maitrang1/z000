const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-scie-sema"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.semanticscholar.org/graph/v1/paper/search?query=zig&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.semanticscholar.org/graph/v1/paper/search?query={{1}}&limit=20&fields=title,year,url", .pick = "data[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.semanticscholar.org/graph/v1/paper/{{p1}}?fields=title,abstract,year,url" } };

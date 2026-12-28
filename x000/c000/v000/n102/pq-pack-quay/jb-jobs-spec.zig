const reqs = @import("rq-reqs-make.zig"); pub const name = "pq-pack-quay"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://quay.io/api/v1/discovery", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://quay.io/api/v1/find/repositories?query={{1}}", .pick = "results[]" }, .{ .name = "tags", .meth = .get, .help = "orgz name", .argn = 2, .urlz = "https://quay.io/api/v1/repository/{{1}}/{{2}}/tag/?limit=50", .pick = "tags[].name" } };

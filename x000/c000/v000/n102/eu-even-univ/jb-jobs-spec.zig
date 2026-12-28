const reqs = @import("rq-reqs-make.zig"); pub const name = "eu-even-univ"; pub const hint = " - put a Universe API access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://www.universe.com/graphql", .body = "{\"query\":\"{__typename}\"}", .kind = .json, .say = "up" }, .{ .name = "find", .meth = .post, .help = "quer", .argn = 1, .urlz = "https://www.universe.com/graphql", .body = "{\"query\":\"{{1}}\"}", .kind = .json, .pick = "data" } };

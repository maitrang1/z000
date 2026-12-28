const reqs = @import("rq-reqs-make.zig"); pub const name = "bs-bill-stig"; pub const hint = " - put the Stigg server API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-KEY", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://api.stigg.io/graphql", .body = "{\"query\":\"{__typename}\"}", .kind = .json, .say = "up" }, .{ .name = "find", .meth = .post, .help = "quer", .argn = 1, .urlz = "https://api.stigg.io/graphql", .body = "{\"query\":\"{{1}}\"}", .kind = .json, .pick = "data" } };

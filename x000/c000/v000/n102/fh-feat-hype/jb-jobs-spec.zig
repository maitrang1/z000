const reqs = @import("rq-reqs-make.zig"); pub const name = "fh-feat-hype"; pub const hint = " - put the Hypertune project token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "edge.hypertune.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "find", .meth = .post, .help = "quer", .argn = 1, .urlz = "https://{{c.host}}/graphql?token={{k}}", .body = "{\"query\":\"{{1}}\"}", .kind = .json, .pick = "data" } };

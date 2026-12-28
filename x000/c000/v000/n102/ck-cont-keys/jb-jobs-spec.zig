const reqs = @import("rq-reqs-make.zig"); pub const name = "ck-cont-keys"; pub const hint = " - put a session token (any value if your API is open) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/api/graphql", .body = "{\"query\":\"{ __typename }\"}", .kind = .json, .say = "up" }, .{ .name = "find", .meth = .post, .help = "graphql", .argn = 1, .urlz = "https://{{c.host}}/api/graphql", .body = "{\"query\":\"{{1}}\"}", .kind = .json, .pick = "data" } };

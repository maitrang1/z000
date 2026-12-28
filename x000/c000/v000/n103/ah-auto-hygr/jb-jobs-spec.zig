const reqs = @import("rq-reqs-make.zig"); pub const name = "ah-auto-hygr"; pub const hint = " - put a permanent auth token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.hosn}}/v2/{{c.proj}}/master", .body = "{\"query\":\"{__typename}\"}", .kind = .json, .say = "up" }, .{ .name = "quer", .meth = .post, .help = "graphql", .argn = 1, .urlz = "https://{{c.hosn}}/v2/{{c.proj}}/master", .body = "{\"query\":\"{{1}}\"}", .kind = .json, .pick = "data" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-spor-plar"; pub const hint = " - put a Polar AccessLink access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.polaraccesslink.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "exer", .meth = .get, .urlz = "https://{{c.host}}/v3/exercises" }, .{ .name = "user", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/v3/users/{{1}}" } };

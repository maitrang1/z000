const reqs = @import("rq-reqs-make.zig"); pub const name = "ll-lang-luna"; pub const hint = " - put a Lunary private key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.lunary.ai" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/health", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/runs?type=llm&limit=20" }, .{ .name = "getz", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/v1/runs/{{1}}" } };

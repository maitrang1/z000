const reqs = @import("rq-reqs-make.zig"); pub const name = "lp-lang-pyda"; pub const hint = " - put a Logfire read token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "logfire-us.pydantic.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/query?sql=select+1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://{{c.host}}/v1/query?sql={{1}}" } };

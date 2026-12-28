const reqs = @import("rq-reqs-make.zig"); pub const name = "cl-cicd-loca"; pub const hint = " - put a LocalOps API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "sdk.localops.co" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/environments?limit=1", .say = "up" }, .{ .name = "envz", .meth = .get, .urlz = "https://{{c.host}}/v1/environments" }, .{ .name = "serv", .meth = .get, .help = "envz", .argn = 1, .urlz = "https://{{c.host}}/v1/environments/{{1}}/services" } };

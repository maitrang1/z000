const reqs = @import("rq-reqs-make.zig"); pub const name = "cq-code-qase"; pub const hint = " - put a Qase API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.qase.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "Token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/project?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/project", .pick = "result.entities[].code" }, .{ .name = "case", .meth = .get, .help = "code", .argn = 1, .urlz = "https://{{c.host}}/v1/case/{{1}}" }, .{ .name = "runz", .meth = .get, .help = "code", .argn = 1, .urlz = "https://{{c.host}}/v1/run/{{1}}" } };

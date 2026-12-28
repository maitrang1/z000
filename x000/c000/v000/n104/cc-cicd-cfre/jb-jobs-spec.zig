const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-cicd-cfre"; pub const hint = " - put a Codefresh API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "g.codefresh.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/pipelines?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/pipelines" }, .{ .name = "runz", .meth = .post, .help = "pipe-id", .argn = 1, .urlz = "https://{{c.host}}/api/pipelines/run/{{1}}", .body = "{}", .kind = .json, .live = true } };

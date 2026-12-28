const reqs = @import("rq-reqs-make.zig"); pub const name = "cw-cicd-wood"; pub const hint = " - put a Woodpecker personal token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "ci.codeberg.org" }, .{ "repo", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/user", .pick = "login" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/repos/{{c.repo}}/pipelines" }, .{ .name = "runz", .meth = .post, .help = "brch", .argn = 1, .urlz = "https://{{c.host}}/api/repos/{{c.repo}}/pipelines", .body = "{\"branch\":\"{{1}}\"}", .kind = .json, .live = true } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-cicd-circ"; pub const hint = " - put a CircleCI personal API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "circleci.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "circle-token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/me", .say = "up" }, .{ .name = "list", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/api/v2/project/{{p1}}/pipeline" }, .{ .name = "runz", .meth = .post, .help = "slug brnc", .argn = 2, .urlz = "https://{{c.host}}/api/v2/project/{{p1}}/pipeline", .body = "{\"branch\":\"{{2}}\"}", .kind = .json, .live = true } };

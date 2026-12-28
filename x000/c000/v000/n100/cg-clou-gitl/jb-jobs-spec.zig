const reqs = @import("rq-reqs-make.zig"); pub const name = "cg-clou-gitl"; pub const hint = " - put a GitLab personal access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "PRIVATE-TOKEN", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://gitlab.com/api/v4/user", .pick = "username" }, .{ .name = "list", .meth = .get, .urlz = "https://gitlab.com/api/v4/projects?membership=true&per_page=50", .pick = "[].path_with_namespace" }, .{ .name = "emit", .meth = .emit, .help = "proj brch", .argn = 2, .urlz = "https://gitlab.com/-/ide/project/{{1}}/edit/{{2}}/-/\\n" } };

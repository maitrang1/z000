const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-code-free"; pub const hint = " - put a gitlab.freedesktop.org access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "PRIVATE-TOKEN", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://gitlab.freedesktop.org/api/v4/user", .pick = "username" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://gitlab.freedesktop.org/api/v4/projects?search={{1}}", .pick = "[].path_with_namespace" }, .{ .name = "getz", .meth = .get, .help = "proj", .argn = 1, .urlz = "https://gitlab.freedesktop.org/api/v4/projects/{{1}}" } };

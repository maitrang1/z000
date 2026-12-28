const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-stat-code"; pub const hint = " - put a Codeberg access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "codeberg.org" }, .{ "hosp", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/user", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/user/repos", .pick = "[].full_name" }, .{ .name = "page", .meth = .get, .help = "path out-file", .argn = 2, .urlz = "https://{{c.hosp}}/{{p1}}", .save = 2 } };

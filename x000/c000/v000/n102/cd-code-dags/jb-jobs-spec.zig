const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-code-dags"; pub const hint = " - put a DagsHub access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://dagshub.com/api/v1/user", .pick = "username" }, .{ .name = "list", .meth = .get, .urlz = "https://dagshub.com/api/v1/user/repos", .pick = "[].full_name" }, .{ .name = "make", .meth = .post, .help = "name", .argn = 1, .urlz = "https://dagshub.com/api/v1/user/repos", .body = "{\"name\":\"{{1}}\",\"private\":true}", .kind = .json, .pick = "html_url", .live = true } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ir-issu-redm"; pub const hint = " - put your Redmine API access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-redmine-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/users/current.json", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/issues.json?limit=20" }, .{ .name = "make", .meth = .post, .help = "proj subj", .argn = 2, .urlz = "https://{{c.host}}/issues.json", .body = "{\"issue\":{\"project_id\":\"{{1}}\",\"subject\":\"{{2}}\"}}", .kind = .json, .pick = "issue.id", .live = true } };

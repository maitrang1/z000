const reqs = @import("rq-reqs-make.zig"); pub const name = "ek-educ-kagg"; pub const hint = " - put \"username:key\" from kaggle.json in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "www.kaggle.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/datasets/list?page=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/v1/datasets/list?search={{1}}" }, .{ .name = "file", .meth = .get, .help = "ownr name", .argn = 2, .urlz = "https://{{c.host}}/api/v1/datasets/list/{{1}}/{{2}}" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-plat-pyth"; pub const hint = " - put the PythonAnywhere API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "user", "" }, .{ "host", "www.pythonanywhere.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v0/user/{{c.user}}/cpu/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v0/user/{{c.user}}/webapps/" }, .{ .name = "load", .meth = .post, .help = "doma", .argn = 1, .urlz = "https://{{c.host}}/api/v0/user/{{c.user}}/webapps/{{1}}/reload/", .say = "reloaded", .live = true } };

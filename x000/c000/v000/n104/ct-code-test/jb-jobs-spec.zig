const reqs = @import("rq-reqs-make.zig"); pub const name = "ct-code-test"; pub const hint = " - put the Testomat project reporting key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.testomat.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "runz", .meth = .post, .help = "titl", .argn = 1, .urlz = "https://{{c.host}}/api/reporter", .body = "{\"api_key\":\"{{k}}\",\"title\":\"{{1}}\"}", .kind = .json, .pick = "uid", .live = true } };

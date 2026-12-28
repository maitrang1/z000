const reqs = @import("rq-reqs-make.zig"); pub const name = "sz-scre-zenr"; pub const hint = " - put a ZenRows API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.zenrows.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/?apikey={{k}}&url=https%3A%2F%2Fexample.com", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "link outf", .argn = 2, .urlz = "https://{{c.host}}/v1/?apikey={{k}}&url={{1}}&js_render=true&screenshot=true", .save = 2 } };

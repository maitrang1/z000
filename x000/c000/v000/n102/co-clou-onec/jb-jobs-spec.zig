const reqs = @import("rq-reqs-make.zig"); pub const name = "co-clou-onec"; pub const hint = " - put the OneCompiler API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.onecompiler.com/", .say = "up" }, .{ .name = "runz", .meth = .post, .help = "lang name path", .argn = 3, .urlz = "https://api.onecompiler.com/v1/run", .body = "{\"language\":\"{{1}}\",\"files\":[{\"name\":\"{{2}}\",\"content\":\"{{t3}}\"}]}", .kind = .json, .pick = "stdout", .live = true }, .{ .name = "emit", .meth = .emit, .help = "lang", .argn = 1, .urlz = "https://onecompiler.com/{{1}}\\n" } };

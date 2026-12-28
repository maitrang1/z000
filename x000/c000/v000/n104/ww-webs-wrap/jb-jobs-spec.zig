const reqs = @import("rq-reqs-make.zig"); pub const name = "ww-webs-wrap"; pub const hint = " - put the wrapapi API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://wrapapi.com/", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://wrapapi.com/use/google/search/web/latest?wrapAPIKey={{k}}&query={{1}}" } };

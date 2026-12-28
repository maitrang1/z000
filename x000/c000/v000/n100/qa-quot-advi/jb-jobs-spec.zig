const reqs = @import("rq-reqs-make.zig"); pub const name = "qa-quot-advi"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.adviceslip.com/advice", .say = "up" }, .{ .name = "rand", .meth = .get, .urlz = "https://api.adviceslip.com/advice", .pick = "slip.advice" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.adviceslip.com/advice/search/{{1}}" } };

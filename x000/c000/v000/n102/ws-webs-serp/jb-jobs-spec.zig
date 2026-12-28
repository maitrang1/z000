const reqs = @import("rq-reqs-make.zig"); pub const name = "ws-webs-serp"; pub const hint = " - put the SerpApi key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://serpapi.com/account?api_key={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://serpapi.com/search.json?q={{1}}&api_key={{k}}", .pick = "organic_results[]" } };

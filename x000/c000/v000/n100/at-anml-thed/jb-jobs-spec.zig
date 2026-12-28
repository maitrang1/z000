const reqs = @import("rq-reqs-make.zig"); pub const name = "at-anml-thed"; pub const hint = " - put the TheDogAPI key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.thedogapi.com/v1/breeds?limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://api.thedogapi.com/v1/breeds/search?q={{1}}" }, .{ .name = "rand", .meth = .get, .urlz = "https://api.thedogapi.com/v1/images/search", .pick = "[].url" } };

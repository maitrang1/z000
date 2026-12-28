const reqs = @import("rq-reqs-make.zig"); pub const name = "fd-food-dmjs"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dummyjson.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/recipes?limit=10" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/recipes/search?q={{1}}" }, .{ .name = "getz", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/recipes/{{1}}" } };

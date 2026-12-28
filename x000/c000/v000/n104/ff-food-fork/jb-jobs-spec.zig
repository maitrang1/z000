const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-food-fork"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "forkify-api.jonas.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/recipes?search=pizza", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/api/v2/recipes?search={{1}}", .pick = "data.recipes[]" }, .{ .name = "info", .meth = .get, .help = "idnt", .argn = 1, .urlz = "https://{{c.host}}/api/v2/recipes/{{1}}", .pick = "data.recipe" } };

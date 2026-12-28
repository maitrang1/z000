const reqs = @import("rq-reqs-make.zig"); pub const name = "fs-food-spoo"; pub const hint = " - put a Spoonacular API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.spoonacular.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/food/ingredients/search?query=apple&number=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/recipes/complexSearch?query={{1}}&number=5", .pick = "results[].title" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/recipes/{{1}}/information" } };

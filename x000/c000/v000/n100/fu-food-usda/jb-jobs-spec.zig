const reqs = @import("rq-reqs-make.zig"); pub const name = "fu-food-usda"; pub const hint = " - put an api.data.gov key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.nal.usda.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Api-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/fdc/v1/foods/search?query=apple&pageSize=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/fdc/v1/foods/search?query={{1}}&pageSize=20", .pick = "foods[].description" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/fdc/v1/food/{{1}}" } };

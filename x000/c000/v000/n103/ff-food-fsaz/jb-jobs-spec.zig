const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-food-fsaz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.ratings.food.gov.uk" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-version", "2" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/Authorities/basic?pageSize=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/Establishments?name={{1}}&pageSize=10", .pick = "establishments[].BusinessName" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/Establishments/{{1}}" } };

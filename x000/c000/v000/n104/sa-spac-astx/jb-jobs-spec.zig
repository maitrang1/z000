const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-spac-astx"; pub const hint = " - put the AstronomyAPI id and secret as ID:SECRET in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.astronomyapi.com/api/v2/bodies", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.astronomyapi.com/api/v2/search?term={{1}}", .pick = "data" } };

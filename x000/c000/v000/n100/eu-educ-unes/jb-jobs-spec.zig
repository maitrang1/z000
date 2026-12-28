const reqs = @import("rq-reqs-make.zig"); pub const name = "eu-educ-unes"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.uis.unesco.org/api/public/definitions/indicators", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "indi geoz", .argn = 2, .urlz = "https://api.uis.unesco.org/api/public/data/indicators?indicator={{1}}&geoUnit={{2}}" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "et-even-thes"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "tokn", "123" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.thesportsdb.com/api/v1/json/{{c.tokn}}/all_sports.php", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://www.thesportsdb.com/api/v1/json/{{c.tokn}}/searchteams.php?t={{1}}" }, .{ .name = "next", .meth = .get, .help = "team", .argn = 1, .urlz = "https://www.thesportsdb.com/api/v1/json/{{c.tokn}}/eventsnext.php?id={{1}}" } };

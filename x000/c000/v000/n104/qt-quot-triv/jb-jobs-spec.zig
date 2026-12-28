const reqs = @import("rq-reqs-make.zig"); pub const name = "qt-quot-triv"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "the-trivia-api.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/questions?limit=1", .say = "up" }, .{ .name = "rand", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/v2/questions?limit={{1}}" }, .{ .name = "catg", .meth = .get, .help = "catg", .argn = 1, .urlz = "https://{{c.host}}/v2/questions?limit=10&categories={{1}}" } };

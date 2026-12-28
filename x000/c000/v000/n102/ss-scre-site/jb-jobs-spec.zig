const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-scre-site"; pub const hint = " - put the Site-Shot user key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.site-shot.com/", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "link out.", .argn = 2, .urlz = "https://api.site-shot.com/?url={{1}}&userkey={{k}}&width=1280&height=720&format=png", .save = 2 } };

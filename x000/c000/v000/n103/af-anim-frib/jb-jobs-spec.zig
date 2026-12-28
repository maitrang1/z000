const reqs = @import("rq-reqs-make.zig"); pub const name = "af-anim-frib"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "raw.githubusercontent.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/Fribb/anime-lists/master/README.md", .say = "up" }, .{ .name = "down", .meth = .get, .help = "out-json", .argn = 1, .urlz = "https://{{c.host}}/Fribb/anime-lists/master/anime-list-mini.json", .save = 1 } };

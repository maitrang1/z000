const reqs = @import("rq-reqs-make.zig"); pub const name = "aa-anim-aodb"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.github.com/repos/manami-project/anime-offline-database/releases/latest", .pick = "tag_name" }, .{ .name = "getz", .meth = .get, .help = "out.", .argn = 1, .urlz = "https://github.com/manami-project/anime-offline-database/releases/latest/download/anime-offline-database-minified.json", .save = 1 }, .{ .name = "find", .meth = .exec, .help = "path word", .argn = 2, .body = "grep\n-i\n-o\n\"title\":\"[^\"]*{{2}}[^\"]*\"\n{{1}}", .kind = .text } };

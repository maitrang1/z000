const reqs = @import("rq-reqs-make.zig"); pub const name = "am-anim-mang"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.mangadex.org/ping", .say = "up" }, .{ .name = "find", .meth = .get, .help = "titl", .argn = 1, .urlz = "https://api.mangadex.org/manga?title={{1}}&limit=20", .pick = "data[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.mangadex.org/manga/{{1}}" } };

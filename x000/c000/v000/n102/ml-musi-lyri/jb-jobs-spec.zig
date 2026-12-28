const reqs = @import("rq-reqs-make.zig"); pub const name = "ml-musi-lyri"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.lyrics.ovh/suggest/adele", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.lyrics.ovh/suggest/{{1}}", .pick = "data[]" }, .{ .name = "getz", .meth = .get, .help = "band song", .argn = 2, .urlz = "https://api.lyrics.ovh/v1/{{1}}/{{2}}", .pick = "lyrics" } };

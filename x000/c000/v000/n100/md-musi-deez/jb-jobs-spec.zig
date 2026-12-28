const reqs = @import("rq-reqs-make.zig"); pub const name = "md-musi-deez"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.deezer.com/infos", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.deezer.com/search?q={{1}}", .pick = "data[]" }, .{ .name = "albm", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.deezer.com/album/{{1}}" } };

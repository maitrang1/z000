const reqs = @import("rq-reqs-make.zig"); pub const name = "at-anim-tmdb"; pub const hint = " - put the TMDB read access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.themoviedb.org/3/authentication", .say = "up" }, .{ .name = "find", .meth = .get, .help = "titl", .argn = 1, .urlz = "https://api.themoviedb.org/3/search/tv?query={{1}}", .pick = "results[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.themoviedb.org/3/tv/{{1}}" } };

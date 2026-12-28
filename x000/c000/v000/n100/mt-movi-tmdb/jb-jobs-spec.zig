const reqs = @import("rq-reqs-make.zig"); pub const name = "mt-movi-tmdb"; pub const hint = " - put an API Read Access Token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.themoviedb.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/3/authentication", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/3/search/multi?query={{1}}", .pick = "results[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/3/movie/{{1}}" } };

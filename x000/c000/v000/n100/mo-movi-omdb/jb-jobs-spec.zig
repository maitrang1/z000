const reqs = @import("rq-reqs-make.zig"); pub const name = "mo-movi-omdb"; pub const hint = " - put the OMDb API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.omdbapi.com/?i=tt0111161&apikey={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "titl", .argn = 1, .urlz = "https://www.omdbapi.com/?s={{1}}&apikey={{k}}", .pick = "Search[]" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://www.omdbapi.com/?i={{1}}&apikey={{k}}" } };

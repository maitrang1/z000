const reqs = @import("rq-reqs-make.zig"); pub const name = "ba-book-apib"; pub const hint = " - put the API.Bible key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.scripture.api.bible/v1/bibles", .say = "up" }, .{ .name = "book", .meth = .get, .help = "bibl", .argn = 1, .urlz = "https://api.scripture.api.bible/v1/bibles/{{1}}/books", .pick = "data[]" }, .{ .name = "find", .meth = .get, .help = "bibl word", .argn = 2, .urlz = "https://api.scripture.api.bible/v1/bibles/{{1}}/search?query={{2}}", .pick = "data" } };

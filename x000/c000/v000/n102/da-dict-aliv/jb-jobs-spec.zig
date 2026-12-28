const reqs = @import("rq-reqs-make.zig"); pub const name = "da-dict-aliv"; pub const hint = " - put the RapidAPI key for KanjiAlive in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-RapidAPI-Key", "{{k}}" }, .{ "X-RapidAPI-Host", "kanjialive-api.p.rapidapi.com" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://kanjialive-api.p.rapidapi.com/api/public/search/oya", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://kanjialive-api.p.rapidapi.com/api/public/search/{{1}}" }, .{ .name = "getz", .meth = .get, .help = "char", .argn = 1, .urlz = "https://kanjialive-api.p.rapidapi.com/api/public/kanji/{{1}}" } };

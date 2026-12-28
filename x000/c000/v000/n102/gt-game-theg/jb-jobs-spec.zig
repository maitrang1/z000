const reqs = @import("rq-reqs-make.zig"); pub const name = "gt-game-theg"; pub const hint = " - put the TheGamesDB API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.thegamesdb.net/v1/Platforms?apikey={{k}}", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://api.thegamesdb.net/v1/Games/ByGameName?apikey={{k}}&name={{1}}", .pick = "data.games[]" }, .{ .name = "arts", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.thegamesdb.net/v1/Games/Images?apikey={{k}}&games_id={{1}}", .pick = "data" } };

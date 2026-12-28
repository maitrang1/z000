const reqs = @import("rq-reqs-make.zig"); pub const name = "gh-game-hypi"; pub const hint = " - put the Hypixel API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.hypixel.net/v2/counts", .say = "up" }, .{ .name = "user", .meth = .get, .help = "uuid", .argn = 1, .urlz = "https://api.hypixel.net/v2/player?uuid={{1}}" }, .{ .name = "game", .meth = .get, .urlz = "https://api.hypixel.net/v2/resources/games", .pick = "games" } };

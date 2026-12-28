const reqs = @import("rq-reqs-make.zig"); pub const name = "gb-game-boar"; pub const hint = " - put the BoardGameGeek application token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://boardgamegeek.com/xmlapi2/thing?id=13", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://boardgamegeek.com/xmlapi2/search?type=boardgame&query={{1}}" }, .{ .name = "game", .meth = .get, .help = "idnt", .argn = 1, .urlz = "https://boardgamegeek.com/xmlapi2/thing?id={{1}}" } };

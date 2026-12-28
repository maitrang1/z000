const reqs = @import("rq-reqs-make.zig"); pub const name = "gs-game-scry"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.scryfall.com/cards/named?exact=Island", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://api.scryfall.com/cards/search?q={{1}}", .pick = "data[].name" }, .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://api.scryfall.com/cards/named?fuzzy={{1}}" } };

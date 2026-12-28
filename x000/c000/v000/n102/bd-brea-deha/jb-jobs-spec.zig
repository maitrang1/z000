const reqs = @import("rq-reqs-make.zig"); pub const name = "bd-brea-deha"; pub const hint = " - put the Dehash.lt account as user@example.com:apikey in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://dehash.lt/api.php", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "hash", .argn = 1, .urlz = "https://dehash.lt/api.php?json&email={{k1}}&key={{k2}}&search={{1}}" } };

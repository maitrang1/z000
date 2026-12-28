const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-spor-coll"; pub const hint = " - put the CollegeFootballData API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.collegefootballdata.com/conferences", .say = "up" }, .{ .name = "game", .meth = .get, .help = "year week", .argn = 2, .urlz = "https://api.collegefootballdata.com/games?year={{1}}&week={{2}}" }, .{ .name = "team", .meth = .get, .urlz = "https://api.collegefootballdata.com/teams" } };

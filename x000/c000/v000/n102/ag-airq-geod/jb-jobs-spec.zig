const reqs = @import("rq-reqs-make.zig"); pub const name = "ag-airq-geod"; pub const hint = " - put the Geod'air API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.geodair.fr/api-ext/MoyH/export?date=01%2F01%2F2026&polluant=03", .say = "up" }, .{ .name = "expo", .meth = .get, .help = "date poll", .argn = 2, .urlz = "https://www.geodair.fr/api-ext/MoyH/export?date={{1}}&polluant={{2}}" }, .{ .name = "getz", .meth = .get, .help = "iden out.", .argn = 2, .urlz = "https://www.geodair.fr/api-ext/download?id={{1}}", .save = 2 } };

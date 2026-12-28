const reqs = @import("rq-reqs-make.zig"); pub const name = "bb-brea-brea"; pub const hint = " - put your RapidAPI key for BreachDirectory in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-RapidAPI-Key", "{{k}}" }, .{ "X-RapidAPI-Host", "breachdirectory.p.rapidapi.com" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://breachdirectory.p.rapidapi.com/?func=auto&term=test%40example.com", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "mail", .argn = 1, .urlz = "https://breachdirectory.p.rapidapi.com/?func=auto&term={{1}}" } };

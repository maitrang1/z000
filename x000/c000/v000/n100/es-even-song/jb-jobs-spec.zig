const reqs = @import("rq-reqs-make.zig"); pub const name = "es-even-song"; pub const hint = " - put the Songkick API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.songkick.com/api/3.0/search/artists.json?apikey={{k}}&query=muse", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://api.songkick.com/api/3.0/search/artists.json?apikey={{k}}&query={{1}}" }, .{ .name = "list", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.songkick.com/api/3.0/artists/{{1}}/calendar.json?apikey={{k}}" } };

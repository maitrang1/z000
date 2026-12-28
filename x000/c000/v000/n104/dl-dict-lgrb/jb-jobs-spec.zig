const reqs = @import("rq-reqs-make.zig"); pub const name = "dl-dict-lgrb"; pub const hint = " - put a RapidAPI key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "lingua-robot.p.rapidapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-rapidapi-key", "{{k}}" }, .{ "x-rapidapi-host", "lingua-robot.p.rapidapi.com" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "word", .meth = .get, .help = "term", .argn = 1, .urlz = "https://{{c.host}}/language/v1/entries/en/{{1}}" } };

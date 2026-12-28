const reqs = @import("rq-reqs-make.zig"); pub const name = "dc-dict-camb"; pub const hint = " - put a Cambridge access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "dictionary.cambridge.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "accesskey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/dictionaries", .say = "up" }, .{ .name = "word", .meth = .get, .help = "dict-code word", .argn = 2, .urlz = "https://{{c.host}}/api/v1/dictionaries/{{1}}/search/first/?q={{2}}&format=html", .pick = "entryContent" } };

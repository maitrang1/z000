const reqs = @import("rq-reqs-make.zig"); pub const name = "ae-artx-euro"; pub const hint = " - put a Europeana API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.europeana.eu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/record/v2/search.json?query=art&rows=0", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/record/v2/search.json?query={{1}}&rows=10", .pick = "items[].title" }, .{ .name = "getz", .meth = .get, .help = "record-id", .argn = 1, .urlz = "https://{{c.host}}/record/v2/{{p1}}.json" } };

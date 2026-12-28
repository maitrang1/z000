const reqs = @import("rq-reqs-make.zig"); pub const name = "es-even-setl"; pub const hint = " - put a free setlist.fm API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.setlist.fm" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/rest/1.0/search/countries", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/rest/1.0/search/setlists?artistName={{1}}" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/rest/1.0/setlist/{{1}}" } };

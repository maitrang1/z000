const reqs = @import("rq-reqs-make.zig"); pub const name = "ah-artx-harv"; pub const hint = " - put a Harvard Art Museums API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.harvardartmuseums.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/object?apikey={{k}}&size=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/object?apikey={{k}}&keyword={{1}}&size=10&hasimage=1" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/object/{{1}}?apikey={{k}}" } };

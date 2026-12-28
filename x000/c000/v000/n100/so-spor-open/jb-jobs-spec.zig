const reqs = @import("rq-reqs-make.zig"); pub const name = "so-spor-open"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.openligadb.de/getavailableleagues", .say = "up" }, .{ .name = "matc", .meth = .get, .help = "leag year", .argn = 2, .urlz = "https://api.openligadb.de/getmatchdata/{{1}}/{{2}}" }, .{ .name = "tabl", .meth = .get, .help = "leag year", .argn = 2, .urlz = "https://api.openligadb.de/getbltable/{{1}}/{{2}}" } };

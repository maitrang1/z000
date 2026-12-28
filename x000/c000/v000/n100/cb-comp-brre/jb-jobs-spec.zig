const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-comp-brre"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://data.brreg.no/enhetsregisteret/api", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://data.brreg.no/enhetsregisteret/api/enheter?navn={{1}}&size=20" }, .{ .name = "getz", .meth = .get, .help = "orgn", .argn = 1, .urlz = "https://data.brreg.no/enhetsregisteret/api/enheter/{{1}}" } };

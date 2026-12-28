const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-envi-eeaz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://discodata.eea.europa.eu/sql?query=select%201&p=1&nrOfHits=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "quer", .argn = 1, .urlz = "https://discodata.eea.europa.eu/sql?query={{1}}&p=1&nrOfHits=50", .pick = "results[]" } };

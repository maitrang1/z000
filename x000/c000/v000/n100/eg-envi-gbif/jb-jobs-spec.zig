const reqs = @import("rq-reqs-make.zig"); pub const name = "eg-envi-gbif"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.gbif.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/occurrence/search?limit=0", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/species/search?q={{1}}&limit=10", .pick = "results[].scientificName" }, .{ .name = "occu", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/occurrence/search?scientificName={{1}}&limit=10", .pick = "results" } };

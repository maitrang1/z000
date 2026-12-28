const reqs = @import("rq-reqs-make.zig"); pub const name = "sg-scie-gbif"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.gbif.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/species/1", .say = "up" }, .{ .name = "spec", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/species/match?name={{1}}", .pick = "scientificName" }, .{ .name = "occr", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/occurrence/search?limit=20&scientificName={{1}}", .pick = "results[]" } };

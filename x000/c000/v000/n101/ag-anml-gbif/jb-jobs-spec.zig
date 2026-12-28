const reqs = @import("rq-reqs-make.zig"); pub const name = "ag-anml-gbif"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.gbif.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/species/match?name=Panthera", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/species/search?q={{1}}&limit=10" }, .{ .name = "occr", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1/occurrence/search?taxonKey={{1}}&limit=10" } };

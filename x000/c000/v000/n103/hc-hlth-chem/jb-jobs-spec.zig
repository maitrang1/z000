const reqs = @import("rq-reqs-make.zig"); pub const name = "hc-hlth-chem"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.ebi.ac.uk" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/chembl/api/data/status.json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/chembl/api/data/molecule/search?q={{1}}&format=json&limit=10", .pick = "molecules[].pref_name" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/chembl/api/data/molecule/{{1}}.json" } };

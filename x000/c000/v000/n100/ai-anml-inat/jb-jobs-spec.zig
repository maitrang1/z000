const reqs = @import("rq-reqs-make.zig"); pub const name = "ai-anml-inat"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.inaturalist.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/taxa?per_page=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/taxa?q={{1}}&per_page=20", .pick = "results[].name" }, .{ .name = "seen", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v1/observations?taxon_name={{1}}&per_page=20", .pick = "results[].place_guess" } };

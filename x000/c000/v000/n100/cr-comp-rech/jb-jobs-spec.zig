const reqs = @import("rq-reqs-make.zig"); pub const name = "cr-comp-rech"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "recherche-entreprises.api.gouv.fr" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/search?q=sncf&per_page=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}&per_page=10", .pick = "results[].nom_complet" }, .{ .name = "getz", .meth = .get, .help = "siren", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}&per_page=1", .pick = "results" } };

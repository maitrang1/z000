const reqs = @import("rq-reqs-make.zig"); pub const name = "gw-grap-wiki"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "query.wikidata.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "accept", "application/sparql-results+json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/sparql?query=ASK%7B%7D", .say = "up" }, .{ .name = "find", .meth = .get, .help = "sparql", .argn = 1, .urlz = "https://{{c.host}}/sparql?query={{1}}", .pick = "results.bindings" }, .{ .name = "file", .meth = .post, .help = "sparql-file", .argn = 1, .urlz = "https://{{c.host}}/sparql", .body = "query={{t1}}", .kind = .form, .pick = "results.bindings" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ow-open-wdat"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.wikidata.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/w/api.php?action=query&meta=siteinfo&format=json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/w/api.php?action=wbsearchentities&language=en&format=json&search={{1}}", .pick = "search[].id" }, .{ .name = "sprq", .meth = .get, .help = "sparql", .argn = 1, .urlz = "https://query.wikidata.org/sparql?format=json&query={{1}}", .pick = "results.bindings[]" } };

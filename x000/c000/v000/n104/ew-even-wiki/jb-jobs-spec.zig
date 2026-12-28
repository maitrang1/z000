const reqs = @import("rq-reqs-make.zig"); pub const name = "ew-even-wiki"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "query.wikidata.org" }, .{ "host2", "www.wikidata.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "user-agent", "z000-cli/1.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host2}}/w/api.php?action=wbsearchentities&search={{1}}&language=en&format=json", .pick = "search[].id" }, .{ .name = "sprq", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/sparql?format=json&query={{1}}" } };

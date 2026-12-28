const reqs = @import("rq-reqs-make.zig"); pub const name = "cw-comp-wiki"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "user-agent", "z000-cli/1.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.wikidata.org/w/api.php?action=query&meta=siteinfo&format=json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "name", .argn = 1, .urlz = "https://www.wikidata.org/w/api.php?action=wbsearchentities&language=en&format=json&search={{1}}", .pick = "search[]" }, .{ .name = "info", .meth = .get, .help = "idnt", .argn = 1, .urlz = "https://www.wikidata.org/wiki/Special:EntityData/{{1}}.json" } };

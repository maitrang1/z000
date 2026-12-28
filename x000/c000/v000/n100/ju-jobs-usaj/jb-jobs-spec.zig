const reqs = @import("rq-reqs-make.zig"); pub const name = "ju-jobs-usaj"; pub const hint = " - put a USAJOBS API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "data.usajobs.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "Authorization-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/search?ResultsPerPage=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/api/search?ResultsPerPage=20&Keyword={{1}}", .pick = "SearchResult.SearchResultItems[].MatchedObjectDescriptor.PositionTitle" } };

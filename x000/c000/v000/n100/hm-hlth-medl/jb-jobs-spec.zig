const reqs = @import("rq-reqs-make.zig"); pub const name = "hm-hlth-medl"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://wsearch.nlm.nih.gov/ws/query?db=healthTopics&term=asthma&retmax=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://wsearch.nlm.nih.gov/ws/query?db=healthTopics&term={{1}}&retmax=10" }, .{ .name = "code", .meth = .get, .help = "codz", .argn = 1, .urlz = "https://connect.medlineplus.gov/service?mainSearchCriteria.v.cs=2.16.840.1.113883.6.90&mainSearchCriteria.v.c={{1}}&knowledgeResponseType=application%2Fjson" } };

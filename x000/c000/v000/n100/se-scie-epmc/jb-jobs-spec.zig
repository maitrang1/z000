const reqs = @import("rq-reqs-make.zig"); pub const name = "se-scie-epmc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.ebi.ac.uk" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/europepmc/webservices/rest/search?query=zig&format=json&pageSize=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/europepmc/webservices/rest/search?query={{1}}&format=json&pageSize=10", .pick = "resultList.result[].title" }, .{ .name = "refs", .meth = .get, .help = "pmid", .argn = 1, .urlz = "https://{{c.host}}/europepmc/webservices/rest/MED/{{1}}/references?format=json", .pick = "referenceList.reference" } };

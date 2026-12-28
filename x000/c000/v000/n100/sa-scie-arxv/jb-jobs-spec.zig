const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-scie-arxv"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "export.arxiv.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/query?search_query=all:test&max_results=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/api/query?search_query=all:{{1}}&max_results=10" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/query?id_list={{1}}" } };

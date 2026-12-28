const reqs = @import("rq-reqs-make.zig"); pub const name = "gd-govt-dato"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "datos.gob.es" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/apidata/catalog/dataset.json?_pageSize=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/apidata/catalog/dataset/title/{{1}}.json?_pageSize=10", .pick = "result.items" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/apidata/catalog/dataset/{{1}}.json" } };

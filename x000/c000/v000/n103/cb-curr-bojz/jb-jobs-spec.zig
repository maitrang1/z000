const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-curr-bojz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.stat-search.boj.or.jp" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/getMetadata?db=FM08&format=json&lang=en", .say = "up" }, .{ .name = "data", .meth = .get, .help = "db-name code", .argn = 2, .urlz = "https://{{c.host}}/api/v1/getDataCode?db={{1}}&code={{2}}&format=json&lang=en" } };

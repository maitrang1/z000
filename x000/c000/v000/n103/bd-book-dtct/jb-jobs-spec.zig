const reqs = @import("rq-reqs-make.zig"); pub const name = "bd-book-dtct"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.datacite.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/heartbeat", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/dois?query={{1}}&page%5Bsize%5D=20", .pick = "data[].id" }, .{ .name = "doiz", .meth = .get, .help = "doi", .argn = 1, .urlz = "https://{{c.host}}/dois/{{p1}}", .pick = "data.attributes.titles[].title" } };

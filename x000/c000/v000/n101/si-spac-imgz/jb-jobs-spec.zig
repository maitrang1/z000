const reqs = @import("rq-reqs-make.zig"); pub const name = "si-spac-imgz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "images-api.nasa.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/search?q=moon&page_size=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search?q={{1}}&page_size=10", .pick = "collection.items" }, .{ .name = "asst", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/asset/{{1}}", .pick = "collection.items[].href" } };

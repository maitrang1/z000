const reqs = @import("rq-reqs-make.zig"); pub const name = "bo-book-olib"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "openlibrary.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/search.json?q=a&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/search.json?q={{1}}&limit=20", .pick = "docs[].title" }, .{ .name = "isbn", .meth = .get, .help = "isbn", .argn = 1, .urlz = "https://{{c.host}}/isbn/{{1}}.json" } };

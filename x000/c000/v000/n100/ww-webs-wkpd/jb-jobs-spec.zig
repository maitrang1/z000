const reqs = @import("rq-reqs-make.zig"); pub const name = "ww-webs-wkpd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "en.wikipedia.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/w/api.php?action=query&meta=siteinfo&format=json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/w/api.php?action=query&list=search&srsearch={{1}}&format=json", .pick = "query.search[].title" }, .{ .name = "getz", .meth = .get, .help = "title", .argn = 1, .urlz = "https://{{c.host}}/api/rest_v1/page/summary/{{1}}", .pick = "extract" } };

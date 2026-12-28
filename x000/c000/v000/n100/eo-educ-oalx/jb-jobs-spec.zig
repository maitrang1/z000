const reqs = @import("rq-reqs-make.zig"); pub const name = "eo-educ-oalx"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.openalex.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/works?per_page=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/works?search={{1}}&per_page=20", .pick = "results[].title" }, .{ .name = "inst", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/institutions?search={{1}}&per_page=10", .pick = "results[].display_name" } };

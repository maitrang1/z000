const reqs = @import("rq-reqs-make.zig"); pub const name = "bc-book-cros"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.crossref.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/works?rows=0", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/works?query={{1}}&filter=type:book&rows=10", .pick = "message.items[].title[]" }, .{ .name = "isbn", .meth = .get, .help = "isbn", .argn = 1, .urlz = "https://{{c.host}}/works?filter=isbn:{{1}}", .pick = "message.items" }, .{ .name = "doiz", .meth = .get, .help = "doi", .argn = 1, .urlz = "https://{{c.host}}/works/{{p1}}", .pick = "message" } };

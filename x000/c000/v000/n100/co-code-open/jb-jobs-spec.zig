const reqs = @import("rq-reqs-make.zig"); pub const name = "co-code-open"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8080" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/source/api/v1/system/ping", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/source/api/v1/projects" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/source/api/v1/search?full={{1}}&maxresults=20", .pick = "results" }, .{ .name = "defz", .meth = .get, .help = "symbol", .argn = 1, .urlz = "https://{{c.host}}/source/api/v1/search?def={{1}}&maxresults=20", .pick = "results" } };

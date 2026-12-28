const reqs = @import("rq-reqs-make.zig"); pub const name = "mt-movi-tvma"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.tvmaze.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/shows/1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/search/shows?q={{1}}", .pick = "[].show.name" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/shows/{{1}}" }, .{ .name = "epis", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/shows/{{1}}/episodes", .pick = "[].name" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-educ-exer"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "exercism.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/tracks", .pick = "tracks[].slug" }, .{ .name = "exes", .meth = .get, .help = "trak", .argn = 1, .urlz = "https://{{c.host}}/api/v2/tracks/{{1}}/exercises", .pick = "exercises[].slug" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "pl-pack-last"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "lastscanned.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api", .say = "up" }, .{ .name = "trac", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/api/track/{{1}}" } };

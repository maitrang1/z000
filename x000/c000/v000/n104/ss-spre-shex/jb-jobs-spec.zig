const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spre-shex"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "user", "" }, .{ "apid", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://sheet2api.com/v1/{{c.user}}/{{c.apid}}", .say = "up" }, .{ .name = "rows", .meth = .get, .help = "shet", .argn = 1, .urlz = "https://sheet2api.com/v1/{{c.user}}/{{c.apid}}/{{1}}" } };

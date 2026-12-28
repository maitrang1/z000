const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-scre-peek"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "free.pagepeeker.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/thumbs.php?size=s&url=example.com", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "site out-file", .argn = 2, .urlz = "https://{{c.host}}/v2/thumbs.php?size=x&url={{1}}", .save = 2 } };

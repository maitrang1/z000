const reqs = @import("rq-reqs-make.zig"); pub const name = "mt-malw-thre"; pub const hint = " - put the Threat Jammer API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://dublin.api.threatjammer.com/v1/assess/ip/8.8.8.8", .say = "up" }, .{ .name = "ipad", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://dublin.api.threatjammer.com/v1/assess/ip/{{1}}" } };

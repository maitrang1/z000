const reqs = @import("rq-reqs-make.zig"); pub const name = "fa-frau-anti"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "api.antideo.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/ip/health/8.8.8.8", .say = "up" }, .{ .name = "mail", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/email/{{1}}" }, .{ .name = "ipad", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/ip/health/{{1}}" } };

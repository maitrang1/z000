const reqs = @import("rq-reqs-make.zig"); pub const name = "da-data-antd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.antideo.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "mail", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/email/{{1}}" }, .{ .name = "phon", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/phone/{{1}}" }, .{ .name = "ipin", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/ip/info/{{1}}" } };

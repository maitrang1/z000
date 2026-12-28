const reqs = @import("rq-reqs-make.zig"); pub const name = "dq-dnsz-quad"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dns.quad9.net:5053" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/dns-query?name=example.com", .say = "up" }, .{ .name = "look", .meth = .get, .help = "name type", .argn = 2, .urlz = "https://{{c.host}}/dns-query?name={{1}}&type={{2}}", .pick = "Answer" } };

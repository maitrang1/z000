const reqs = @import("rq-reqs-make.zig"); pub const name = "ii-iplk-ican"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "icanhazip.com" }, .{ "host4", "ipv4.icanhazip.com" }, .{ "host6", "ipv6.icanhazip.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "myip", .meth = .get, .urlz = "https://{{c.host}}/" }, .{ .name = "ipv4", .meth = .get, .urlz = "https://{{c.host4}}/" }, .{ .name = "ipv6", .meth = .get, .urlz = "https://{{c.host6}}/" } };

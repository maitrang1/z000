const reqs = @import("rq-reqs-make.zig"); pub const name = "as-anml-shib"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "shibe.online" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "dogz", .meth = .get, .urlz = "https://{{c.host}}/api/shibes?count=1" }, .{ .name = "cats", .meth = .get, .urlz = "https://{{c.host}}/api/cats?count=1" }, .{ .name = "bird", .meth = .get, .urlz = "https://{{c.host}}/api/birds?count=1" } };

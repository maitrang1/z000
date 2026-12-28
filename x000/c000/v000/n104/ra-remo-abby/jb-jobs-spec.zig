const reqs = @import("rq-reqs-make.zig"); pub const name = "ra-remo-abby"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "proj", "" }, .{ "envn", "production" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.tryabby.com/health", .say = "up" }, .{ .name = "conf", .meth = .get, .urlz = "https://api.tryabby.com/api/v1/data/{{c.proj}}?environment={{c.envn}}" } };

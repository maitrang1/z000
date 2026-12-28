const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spac-swpc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "services.swpc.noaa.gov" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/products/noaa-scales.json", .say = "up" }, .{ .name = "scal", .meth = .get, .urlz = "https://{{c.host}}/products/noaa-scales.json" }, .{ .name = "kpid", .meth = .get, .urlz = "https://{{c.host}}/products/noaa-planetary-k-index.json" }, .{ .name = "alrt", .meth = .get, .urlz = "https://{{c.host}}/products/alerts.json" } };

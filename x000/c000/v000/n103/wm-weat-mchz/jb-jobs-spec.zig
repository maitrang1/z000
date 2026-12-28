const reqs = @import("rq-reqs-make.zig"); pub const name = "wm-weat-mchz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "data.geo.admin.ch" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/stac/v1/collections/ch.meteoschweiz.ogd-local-forecasting", .say = "up" }, .{ .name = "info", .meth = .get, .urlz = "https://{{c.host}}/api/stac/v1/collections/ch.meteoschweiz.ogd-local-forecasting" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/stac/v1/collections/ch.meteoschweiz.ogd-local-forecasting/items?limit=5" } };

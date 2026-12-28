const reqs = @import("rq-reqs-make.zig"); pub const name = "du-disa-ukea"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "environment.data.gov.uk" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/flood-monitoring/id/floods", .pick = "items[].description" }, .{ .name = "area", .meth = .get, .help = "county", .argn = 1, .urlz = "https://{{c.host}}/flood-monitoring/id/floods?county={{1}}" }, .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/flood-monitoring/id/stations?_limit=1", .say = "up" } };

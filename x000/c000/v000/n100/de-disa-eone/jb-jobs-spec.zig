const reqs = @import("rq-reqs-make.zig"); pub const name = "de-disa-eone"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "eonet.gsfc.nasa.gov" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v3/categories", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v3/events?status=open&limit=20", .pick = "events[].title" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/api/v3/events/{{1}}" }, .{ .name = "catz", .meth = .get, .help = "category", .argn = 1, .urlz = "https://{{c.host}}/api/v3/events?category={{1}}&limit=20", .pick = "events[].title" } };

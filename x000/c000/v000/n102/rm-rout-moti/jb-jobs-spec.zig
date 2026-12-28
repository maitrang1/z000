const reqs = @import("rq-reqs-make.zig"); pub const name = "rm-rout-moti"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "localhost:8080" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/geocode?text=a", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/api/v1/geocode?text={{1}}" }, .{ .name = "rout", .meth = .get, .help = "from dest", .argn = 2, .urlz = "https://{{c.host}}/api/v1/plan?fromPlace={{1}}&toPlace={{2}}", .pick = "itineraries[]" } };

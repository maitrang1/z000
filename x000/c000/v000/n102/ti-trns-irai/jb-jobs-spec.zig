const reqs = @import("rq-reqs-make.zig"); pub const name = "ti-trns-irai"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.irail.be/v1/stations/?format=json", .say = "up" }, .{ .name = "live", .meth = .get, .help = "name", .argn = 1, .urlz = "https://api.irail.be/v1/liveboard/?station={{1}}&format=json", .pick = "departures.departure[]" }, .{ .name = "rout", .meth = .get, .help = "from dest", .argn = 2, .urlz = "https://api.irail.be/v1/connections/?from={{1}}&to={{2}}&format=json", .pick = "connection[]" } };

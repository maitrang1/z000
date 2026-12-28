const reqs = @import("rq-reqs-make.zig"); pub const name = "vc-vehi-carq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "www.carqueryapi.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .get, .help = "year", .argn = 1, .urlz = "https://{{c.host}}/api/0.3/?cmd=getMakes&year={{1}}" }, .{ .name = "modl", .meth = .get, .help = "make", .argn = 1, .urlz = "https://{{c.host}}/api/0.3/?cmd=getModels&make={{1}}" } };

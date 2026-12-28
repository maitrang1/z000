const reqs = @import("rq-reqs-make.zig"); pub const name = "hd-holi-dniw"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "date.nager.at" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v3/AvailableCountries", .say = "up" }, .{ .name = "year", .meth = .get, .help = "year", .argn = 1, .urlz = "https://{{c.host}}/api/v3/PublicHolidays/{{1}}/PL", .pick = "[].localName" }, .{ .name = "next", .meth = .get, .urlz = "https://{{c.host}}/api/v3/NextPublicHolidays/PL", .pick = "[].date" } };

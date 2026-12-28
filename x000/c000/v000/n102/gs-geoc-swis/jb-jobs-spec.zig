const reqs = @import("rq-reqs-make.zig"); pub const name = "gs-geoc-swis"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api3.geo.admin.ch/rest/services/api/SearchServer?searchText=bern&type=locations&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://api3.geo.admin.ch/rest/services/api/SearchServer?searchText={{1}}&type=locations&limit=10", .pick = "results[].attrs" } };

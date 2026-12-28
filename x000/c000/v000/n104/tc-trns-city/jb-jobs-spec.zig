const reqs = @import("rq-reqs-make.zig"); pub const name = "tc-trns-city"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "user-agent", "z000-cli/1.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.citybik.es/v2/networks?fields=id", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.citybik.es/v2/networks?fields=id,name,location" }, .{ .name = "netw", .meth = .get, .help = "idnt", .argn = 1, .urlz = "https://api.citybik.es/v2/networks/{{1}}", .pick = "network.stations[]" } };

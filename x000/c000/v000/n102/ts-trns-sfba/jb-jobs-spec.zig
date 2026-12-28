const reqs = @import("rq-reqs-make.zig"); pub const name = "ts-trns-sfba"; pub const hint = " - put the 511.org API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.511.org/transit/operators?api_key={{k}}&format=json", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.511.org/transit/operators?api_key={{k}}&format=json" }, .{ .name = "stop", .meth = .get, .help = "agen code", .argn = 2, .urlz = "https://api.511.org/transit/StopMonitoring?api_key={{k}}&agency={{1}}&stopcode={{2}}&format=json" } };

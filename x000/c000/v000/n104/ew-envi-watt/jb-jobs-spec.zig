const reqs = @import("rq-reqs-make.zig"); pub const name = "ew-envi-watt"; pub const hint = " - put a WattTime token from the login endpoint in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.watttime.org/v3/my-access", .say = "up" }, .{ .name = "regn", .meth = .get, .help = "latt lonn", .argn = 2, .urlz = "https://api.watttime.org/v3/region-from-loc?latitude={{1}}&longitude={{2}}&signal_type=co2_moer" }, .{ .name = "inde", .meth = .get, .help = "regn", .argn = 1, .urlz = "https://api.watttime.org/v3/signal-index?region={{1}}&signal_type=co2_moer" } };

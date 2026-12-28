const reqs = @import("rq-reqs-make.zig"); pub const name = "fp-frau-prox"; pub const hint = " - put the proxycheck.io API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://proxycheck.io/v2/1.1.1.1?key={{k}}", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://proxycheck.io/v2/{{1}}?key={{k}}&vpn=1&risk=1" } };

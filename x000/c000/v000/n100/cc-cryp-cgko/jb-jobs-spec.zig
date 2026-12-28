const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-cryp-cgko"; pub const hint = " - put a CG- demo API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.coingecko.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-cg-demo-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v3/ping", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "coin fiat", .argn = 2, .urlz = "https://{{c.host}}/api/v3/simple/price?ids={{1}}&vs_currencies={{2}}" } };

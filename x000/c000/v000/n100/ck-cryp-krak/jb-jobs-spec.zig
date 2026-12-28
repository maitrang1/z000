const reqs = @import("rq-reqs-make.zig"); pub const name = "ck-cryp-krak"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.kraken.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/0/public/SystemStatus", .say = "up" }, .{ .name = "pric", .meth = .get, .help = "pair", .argn = 1, .urlz = "https://{{c.host}}/0/public/Ticker?pair={{1}}", .pick = "result" }, .{ .name = "hist", .meth = .get, .help = "pair", .argn = 1, .urlz = "https://{{c.host}}/0/public/OHLC?pair={{1}}&interval=1440", .pick = "result" } };

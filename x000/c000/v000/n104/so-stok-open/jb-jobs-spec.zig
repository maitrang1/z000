const reqs = @import("rq-reqs-make.zig"); pub const name = "so-stok-open"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "http://{{c.host}}:6900/openapi.json", .say = "up" }, .{ .name = "quot", .meth = .get, .help = "symb", .argn = 1, .urlz = "http://{{c.host}}:6900/api/v1/equity/price/quote?symbol={{1}}&provider=yfinance" } };

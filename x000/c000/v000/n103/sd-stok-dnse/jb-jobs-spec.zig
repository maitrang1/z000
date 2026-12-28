const reqs = @import("rq-reqs-make.zig"); pub const name = "sd-stok-dnse"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "services.entrade.com.vn" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/chart-api/v2/ohlcs/stock?symbol=FPT&resolution=1D&from=1700000000&to=1700600000", .say = "up" }, .{ .name = "bars", .meth = .get, .help = "symbol from-unix to-unix", .argn = 3, .urlz = "https://{{c.host}}/chart-api/v2/ohlcs/stock?symbol={{1}}&resolution=1D&from={{2}}&to={{3}}" } };

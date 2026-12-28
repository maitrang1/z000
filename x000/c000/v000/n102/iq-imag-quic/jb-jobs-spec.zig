const reqs = @import("rq-reqs-make.zig"); pub const name = "iq-imag-quic"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://quickchart.io/healthcheck", .say = "up" }, .{ .name = "char", .meth = .get, .help = "json out.", .argn = 2, .urlz = "https://quickchart.io/chart?c={{1}}", .save = 2 }, .{ .name = "qrco", .meth = .get, .help = "text out.", .argn = 2, .urlz = "https://quickchart.io/qr?text={{1}}", .save = 2 } };

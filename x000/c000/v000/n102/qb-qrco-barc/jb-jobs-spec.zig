const reqs = @import("rq-reqs-make.zig"); pub const name = "qb-qrco-barc"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://barcodeapi.org/api/128/ok", .say = "up" }, .{ .name = "barc", .meth = .get, .help = "type text out.", .argn = 3, .urlz = "https://barcodeapi.org/api/{{1}}/{{2}}", .save = 3 }, .{ .name = "qrco", .meth = .get, .help = "text out.", .argn = 2, .urlz = "https://barcodeapi.org/api/qr/{{1}}", .save = 2 } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "qr-quot-rons"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ron-swanson-quotes.herokuapp.com/v2/quotes", .say = "up" }, .{ .name = "rand", .meth = .get, .urlz = "https://ron-swanson-quotes.herokuapp.com/v2/quotes", .pick = "[]" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://ron-swanson-quotes.herokuapp.com/v2/quotes/search/{{1}}", .pick = "[]" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "sm-scre-micr"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.microlink.io/?url=https%3A%2F%2Fexample.com", .say = "up" }, .{ .name = "shot", .meth = .get, .help = "link", .argn = 1, .urlz = "https://api.microlink.io/?url={{1}}&screenshot=true&meta=false", .pick = "data.screenshot.url" }, .{ .name = "meta", .meth = .get, .help = "link", .argn = 1, .urlz = "https://api.microlink.io/?url={{1}}", .pick = "data" } };

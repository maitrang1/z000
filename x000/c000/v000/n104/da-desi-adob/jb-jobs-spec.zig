const reqs = @import("rq-reqs-make.zig"); pub const name = "da-desi-adob"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://color.adobe.com/", .say = "up" }, .{ .name = "whel", .meth = .emit, .body = "https://color.adobe.com/create/color-wheel", .kind = .text }, .{ .name = "find", .meth = .emit, .help = "word", .argn = 1, .body = "https://color.adobe.com/search?q={{1}}", .kind = .text } };

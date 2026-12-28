const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-font-fonz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.1001fonts.com/", .say = "up" }, .{ .name = "find", .meth = .emit, .help = "word", .argn = 1, .body = "https://www.1001fonts.com/search.html?search={{1}}", .kind = .text } };

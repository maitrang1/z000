const reqs = @import("rq-reqs-make.zig"); pub const name = "dp-desi-phot"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.photopea.com/api/", .say = "up" }, .{ .name = "emit", .meth = .emit, .help = "link", .argn = 1, .urlz = "https://www.photopea.com#%7B%22files%22%3A%5B%22{{1}}%22%5D%7D\\n" } };

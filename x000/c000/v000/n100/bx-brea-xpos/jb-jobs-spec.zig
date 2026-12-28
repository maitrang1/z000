const reqs = @import("rq-reqs-make.zig"); pub const name = "bx-brea-xpos"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.xposedornot.com/v1/breaches?domain=adobe.com", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "mail", .argn = 1, .urlz = "https://api.xposedornot.com/v1/check-email/{{1}}" }, .{ .name = "list", .meth = .get, .help = "site", .argn = 1, .urlz = "https://api.xposedornot.com/v1/breaches?domain={{1}}" } };

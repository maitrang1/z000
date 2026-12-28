const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-pate-cnip"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://pss-system.cponline.cnipa.gov.cn/", .say = "up" }, .{ .name = "emit", .meth = .emit, .body = "https://pss-system.cponline.cnipa.gov.cn/conventionalSearch\n", .kind = .text } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "mt-mail-tuta"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://app.tuta.com/", .say = "up" }, .{ .name = "emit", .meth = .emit, .body = "https://app.tuta.com/mail\n", .kind = .text }, .{ .name = "comp", .meth = .emit, .help = "addr subj", .argn = 2, .urlz = "mailto:{{1}}?subject={{2}}\\n" } };

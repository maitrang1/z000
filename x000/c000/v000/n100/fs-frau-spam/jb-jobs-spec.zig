const reqs = @import("rq-reqs-make.zig"); pub const name = "fs-frau-spam"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "host\n2.0.0.127.zen.spamhaus.org", .kind = .text, .say = "up" }, .{ .name = "chek", .meth = .exec, .help = "ripv", .argn = 1, .body = "host\n{{1}}.zen.spamhaus.org", .kind = .text }, .{ .name = "site", .meth = .exec, .help = "name", .argn = 1, .body = "host\n{{1}}.dbl.spamhaus.org", .kind = .text } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "dc-dnsz-cont"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "host\nexample.com\n76.76.2.0", .kind = .text, .say = "up" }, .{ .name = "look", .meth = .exec, .help = "name", .argn = 1, .body = "host\n{{1}}\n76.76.2.0", .kind = .text }, .{ .name = "adsz", .meth = .exec, .help = "name", .argn = 1, .body = "host\n{{1}}\n76.76.2.2", .kind = .text } };

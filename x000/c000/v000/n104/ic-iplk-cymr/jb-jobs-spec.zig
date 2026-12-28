const reqs = @import("rq-reqs-make.zig"); pub const name = "ic-iplk-cymr"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "dig\n-v", .kind = .text }, .{ .name = "orig", .meth = .exec, .help = "revi", .argn = 1, .body = "dig\n+short\nTXT\n{{1}}.origin.asn.cymru.com", .kind = .text }, .{ .name = "asnz", .meth = .exec, .help = "asnn", .argn = 1, .body = "dig\n+short\nTXT\nAS{{1}}.asn.cymru.com", .kind = .text } };

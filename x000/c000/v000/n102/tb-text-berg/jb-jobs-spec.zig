const reqs = @import("rq-reqs-make.zig"); pub const name = "tb-text-berg"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "prog", "translateLocally" }, .{ "modl", "en-de-tiny" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.prog}}\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "{{c.prog}}\n-l", .kind = .text }, .{ .name = "tran", .meth = .exec, .help = "path out.", .argn = 2, .body = "{{c.prog}}\n-m\n{{c.modl}}\n-i\n{{1}}\n-o\n{{2}}", .kind = .text, .say = "made" } };

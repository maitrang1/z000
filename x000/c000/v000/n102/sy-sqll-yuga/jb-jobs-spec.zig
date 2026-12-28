const reqs = @import("rq-reqs-make.zig"); pub const name = "sy-sqll-yuga"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "dbur", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "psql\n{{c.dbur}}\n-Atc\nselect 1", .kind = .text, .say = "up" }, .{ .name = "list", .meth = .exec, .body = "psql\n{{c.dbur}}\n-Atc\n\\\\dt", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "quer", .argn = 1, .body = "psql\n{{c.dbur}}\n-Atc\n{{1}}", .kind = .text, .live = true } };

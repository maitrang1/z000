const reqs = @import("rq-reqs-make.zig"); pub const name = "sm-spre-math"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "dbur", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "list", .meth = .exec, .body = "psql\n{{c.dbur}}\n-Atc\n\\\\dt *.*", .kind = .text } };

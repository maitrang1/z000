const reqs = @import("rq-reqs-make.zig"); pub const name = "dt-data-turs"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "dbnm", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "turso\ndb\nshow\n{{c.dbnm}}", .kind = .text, .say = "up" }, .{ .name = "list", .meth = .exec, .body = "turso\ndb\nlist", .kind = .text }, .{ .name = "urlz", .meth = .exec, .body = "turso\ndb\nshow\n{{c.dbnm}}\n--url", .kind = .text }, .{ .name = "dump", .meth = .exec, .body = "turso\ndb\nshell\n{{c.dbnm}}\n.dump", .kind = .text, .live = true } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "fl-fake-lore"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://picsum.photos/v2/list?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .help = "page", .argn = 1, .urlz = "https://picsum.photos/v2/list?page={{1}}&limit=30" }, .{ .name = "info", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://picsum.photos/id/{{1}}/info" } };

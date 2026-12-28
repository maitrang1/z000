const reqs = @import("rq-reqs-make.zig"); pub const name = "el-even-leap"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "orgz", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://events.ticketleap.com/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://events.ticketleap.com/events/{{c.orgz}}" }, .{ .name = "emit", .meth = .emit, .help = "slug", .argn = 1, .urlz = "https://events.ticketleap.com/tickets/{{c.orgz}}/{{1}}\\n" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "qn-quot-numb"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "numbersapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "http://{{c.host}}/42", .say = "up" }, .{ .name = "triv", .meth = .get, .help = "numb", .argn = 1, .urlz = "http://{{c.host}}/{{1}}" }, .{ .name = "date", .meth = .get, .help = "mont dayz", .argn = 2, .urlz = "http://{{c.host}}/{{1}}/{{2}}/date" } };

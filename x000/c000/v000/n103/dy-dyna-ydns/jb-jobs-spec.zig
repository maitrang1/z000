const reqs = @import("rq-reqs-make.zig"); pub const name = "dy-dyna-ydns"; pub const hint = " - put username:secret of the YDNS API in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "ydns.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/ip", .say = "up" }, .{ .name = "setz", .meth = .get, .help = "hostname addr", .argn = 2, .urlz = "https://{{c.host}}/api/v1/update/?host={{1}}&ip={{2}}", .live = true } };

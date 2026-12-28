const reqs = @import("rq-reqs-make.zig"); pub const name = "ww-weat-wttr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "wttr.in" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/Hanoi?format=3", .say = "up" }, .{ .name = "nowz", .meth = .get, .help = "city", .argn = 1, .urlz = "https://{{c.host}}/{{1}}?format=3" }, .{ .name = "fore", .meth = .get, .help = "city", .argn = 1, .urlz = "https://{{c.host}}/{{1}}?format=j1", .pick = "weather" } };

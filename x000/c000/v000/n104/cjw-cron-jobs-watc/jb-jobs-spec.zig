const reqs = @import("rq-reqs-make.zig"); pub const name = "cjw-cron-jobs-watc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "watchgoose.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "ping", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.hosn}}/ping/{{1}}", .say = "sent", .live = true }, .{ .name = "cron", .meth = .emit, .help = "iden comd", .argn = 2, .body = "*/15 * * * * {{2}} && curl -fsS https://{{c.hosn}}/ping/{{1}}\n", .kind = .text }, .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" } };

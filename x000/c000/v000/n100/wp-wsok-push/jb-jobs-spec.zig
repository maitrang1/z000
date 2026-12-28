const reqs = @import("rq-reqs-make.zig"); pub const name = "wp-wsok-push"; pub const hint = " - put key:secret of the Pusher app in the secret dir file ke-keys.txt"; pub const sign = @import("sg-sign-make.zig");
pub const conf = [_][2][]const u8{ .{ "host", "api-mt1.pusher.com" }, .{ "appz", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/apps/{{c.appz}}/channels", .say = "up" }, .{ .name = "send", .meth = .post, .help = "channel event data", .argn = 3, .urlz = "https://{{c.host}}/apps/{{c.appz}}/events", .body = "{\"name\":\"{{2}}\",\"channel\":\"{{1}}\",\"data\":\"{{3}}\"}", .kind = .json, .live = true } };

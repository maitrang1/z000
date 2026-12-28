const reqs = @import("rq-reqs-make.zig"); pub const name = "io-issu-osti"; pub const hint = " - put an osTicket API key (bound to your IP) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/", .say = "up" }, .{ .name = "make", .meth = .post, .help = "mail name subject text", .argn = 4, .urlz = "https://{{c.host}}/api/tickets.json", .body = "{\"email\":\"{{1}}\",\"name\":\"{{2}}\",\"subject\":\"{{3}}\",\"message\":\"{{4}}\"}", .kind = .json, .live = true } };

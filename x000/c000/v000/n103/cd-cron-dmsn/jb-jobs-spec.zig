const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-cron-dmsn"; pub const hint = " - put your API key followed by a colon (key:) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.deadmanssnitch.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/snitches", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/snitches", .pick = "[].status" }, .{ .name = "ping", .meth = .get, .help = "token", .argn = 1, .urlz = "https://nosnch.in/{{1}}", .say = "pinged" } };

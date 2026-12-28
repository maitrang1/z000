const reqs = @import("rq-reqs-make.zig"); pub const name = "ah-auto-hugi"; pub const hint = " - put the Huginn web request agent secret in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "user-id agent-id json", .argn = 3, .urlz = "https://{{c.host}}/users/{{1}}/web_requests/{{2}}/{{k}}", .body = "{{j3}}", .kind = .json, .live = true } };

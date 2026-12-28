const reqs = @import("rq-reqs-make.zig"); pub const name = "es-even-scdr"; pub const hint = " - put channel_id:secret_key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api2.scaledrone.com" }, .{ "chan", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "room message-json", .argn = 2, .urlz = "https://{{c.host}}/{{c.chan}}/{{1}}/publish", .body = "{{j2}}", .kind = .json, .live = true }, .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/{{c.chan}}/stats", .say = "up" } };

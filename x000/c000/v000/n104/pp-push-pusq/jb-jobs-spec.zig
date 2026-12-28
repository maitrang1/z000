const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-push-pusq"; pub const hint = " - put a PushAlert REST API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.pushalert.co" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "api_key={{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/rest/v1/segment/list", .say = "up" }, .{ .name = "send", .meth = .post, .help = "titl text link", .argn = 3, .urlz = "https://{{c.host}}/rest/v1/send", .body = "title={{1}}&message={{2}}&url={{3}}", .kind = .form, .live = true } };

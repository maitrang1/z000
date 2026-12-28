const reqs = @import("rq-reqs-make.zig"); pub const name = "nb-noti-bkls"; pub const hint = " - put the REST API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.backendless.com" }, .{ "appz", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/{{c.appz}}/{{k}}/messaging/default", .body = "{\"message\":\"{{1}}\"}", .kind = .json, .pick = "messageId", .live = true } };

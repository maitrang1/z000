const reqs = @import("rq-reqs-make.zig"); pub const name = "wf-wsok-fast"; pub const hint = " - put a Fastly API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.fastly.com" }, .{ "serv", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "fastly-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/tokens/self", .say = "up" }, .{ .name = "send", .meth = .post, .help = "chan text", .argn = 2, .urlz = "https://{{c.host}}/service/{{c.serv}}/publish/", .body = "{\"items\":[{\"channel\":\"{{1}}\",\"formats\":{\"ws-message\":{\"content\":\"{{2}}\"}}}]}", .kind = .json, .say = "sent", .live = true } };

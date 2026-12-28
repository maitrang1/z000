const reqs = @import("rq-reqs-make.zig"); pub const name = "wc-wsok-conn"; pub const hint = " - put a ConnectyCube session token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.connectycube.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "cb-token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/session", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/chat/Dialog", .pick = "items[].name" }, .{ .name = "send", .meth = .post, .help = "dialog-id text", .argn = 2, .urlz = "https://{{c.host}}/chat/Message", .body = "{\"chat_dialog_id\":\"{{1}}\",\"message\":\"{{2}}\"}", .kind = .json, .live = true } };

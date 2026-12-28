const reqs = @import("rq-reqs-make.zig"); pub const name = "lq-lang-qian"; pub const hint = " - put a Qianfan API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "qianfan.baidubce.com" }, .{ "modl", "ernie-speed-128k" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/models", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v2/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content", .live = true } };

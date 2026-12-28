const reqs = @import("rq-reqs-make.zig"); pub const name = "ls-lang-sens"; pub const hint = " - put the SenseNova API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "modl", "SenseChat-5" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.sensenova.cn/compatible-mode/v1/models", .say = "up" }, .{ .name = "chat", .meth = .post, .help = "prmt", .argn = 1, .urlz = "https://api.sensenova.cn/compatible-mode/v1/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content" } };

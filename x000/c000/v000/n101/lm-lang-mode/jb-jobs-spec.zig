const reqs = @import("rq-reqs-make.zig"); pub const name = "lm-lang-mode"; pub const hint = " - put a ModelScope access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api-inference.modelscope.cn" }, .{ "modl", "Qwen/Qwen3-32B" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/models", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "prmt", .argn = 1, .urlz = "https://{{c.host}}/v1/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content" } };

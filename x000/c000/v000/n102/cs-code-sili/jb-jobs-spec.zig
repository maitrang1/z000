const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-code-sili"; pub const hint = " - put a SiliconFlow API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.siliconflow.com" }, .{ "modl", "Qwen/Qwen2.5-Coder-7B-Instruct" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/models", .say = "up" }, .{ .name = "code", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content", .live = true } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "cl-code-llm7"; pub const hint = " - put an LLM7 token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.llm7.io" }, .{ "modl", "default" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/models", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "prompt", .argn = 1, .urlz = "https://{{c.host}}/v1/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content" } };

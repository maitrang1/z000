const reqs = @import("rq-reqs-make.zig"); pub const name = "co-cont-orou"; pub const hint = " - put an OpenRouter key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "openrouter.ai" }, .{ "modl", "meta-llama/llama-guard-4-12b:free" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/key", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "prmt", .argn = 1, .urlz = "https://{{c.host}}/api/v1/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content" } };

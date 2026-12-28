const reqs = @import("rq-reqs-make.zig"); pub const name = "teo-text-embd-orou"; pub const hint = " - put the OpenRouter API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "modl", "nvidia/nemotron-3.5-embed-8b:free" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://openrouter.ai/api/v1/key", .say = "up" }, .{ .name = "embd", .meth = .post, .help = "text", .argn = 1, .urlz = "https://openrouter.ai/api/v1/embeddings", .body = "{\"model\":\"{{c.modl}}\",\"input\":\"{{1}}\"}", .kind = .json, .pick = "data[].embedding" } };

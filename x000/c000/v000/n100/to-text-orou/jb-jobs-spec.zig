const reqs = @import("rq-reqs-make.zig"); pub const name = "to-text-orou"; pub const hint = " - put the OpenRouter API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "modl", "cohere/rerank-v3.5" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://openrouter.ai/api/v1/key", .say = "up" }, .{ .name = "rank", .meth = .post, .help = "query docs-json", .argn = 2, .urlz = "https://openrouter.ai/api/v1/rerank", .body = "{\"model\":\"{{c.modl}}\",\"query\":\"{{1}}\",\"documents\":{{j2}}}", .kind = .json, .pick = "results[]" } };

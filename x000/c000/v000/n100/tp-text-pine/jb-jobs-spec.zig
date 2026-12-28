const reqs = @import("rq-reqs-make.zig"); pub const name = "tp-text-pine"; pub const hint = " - put the Pinecone API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "modl", "llama-text-embed-v2" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "Api-Key", "{{k}}" }, .{ "X-Pinecone-API-Version", "2025-10" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.pinecone.io/models", .say = "up" }, .{ .name = "embd", .meth = .post, .help = "text", .argn = 1, .urlz = "https://api.pinecone.io/embed", .body = "{\"model\":\"{{c.modl}}\",\"parameters\":{\"input_type\":\"passage\"},\"inputs\":[{\"text\":\"{{1}}\"}]}", .kind = .json, .pick = "data[].values" } };

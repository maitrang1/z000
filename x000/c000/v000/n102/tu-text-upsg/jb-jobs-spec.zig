const reqs = @import("rq-reqs-make.zig"); pub const name = "tu-text-upsg"; pub const hint = " - put an Upstage API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.upstage.ai" }, .{ "modl", "embedding-query" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/models", .say = "up" }, .{ .name = "embd", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/embeddings", .body = "{\"model\":\"{{c.modl}}\",\"input\":\"{{1}}\"}", .kind = .json, .pick = "data[].embedding", .live = true } };

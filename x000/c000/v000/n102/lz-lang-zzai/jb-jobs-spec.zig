const reqs = @import("rq-reqs-make.zig"); pub const name = "lz-lang-zzai"; pub const hint = " - put the Z.ai API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "modl", "glm-4.7-flash" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.z.ai/api/paas/v4/models", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "prmt", .argn = 1, .urlz = "https://api.z.ai/api/paas/v4/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content" } };

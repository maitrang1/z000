const reqs = @import("rq-reqs-make.zig"); pub const name = "gr-gate-requ"; pub const hint = " - put a Requesty API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "router.requesty.ai" }, .{ "modl", "google/gemini-2.0-flash-exp" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/models", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content", .live = true } };

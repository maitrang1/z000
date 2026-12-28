const reqs = @import("rq-reqs-make.zig"); pub const name = "co-code-ovhc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "oai.endpoints.kepler.ai.cloud.ovh.net" }, .{ "modl", "Qwen3-Coder-30B-A3B-Instruct" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/models", .say = "up" }, .{ .name = "askz", .meth = .post, .help = "prmt", .argn = 1, .urlz = "https://{{c.host}}/v1/chat/completions", .body = "{\"model\":\"{{c.modl}}\",\"messages\":[{\"role\":\"user\",\"content\":\"{{1}}\"}]}", .kind = .json, .pick = "choices[].message.content" } };

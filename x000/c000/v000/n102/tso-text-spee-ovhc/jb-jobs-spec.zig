const reqs = @import("rq-reqs-make.zig"); pub const name = "tso-text-spee-ovhc"; pub const hint = " - put the OVHcloud AI Endpoints token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "path", "api/v1/tts/text_to_audio" }, .{ "voic", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "emit", .meth = .post, .help = "text out.", .argn = 2, .urlz = "https://{{c.host}}/{{c.path}}", .body = "{\"text\":\"{{1}}\",\"voice_name\":\"{{c.voic}}\",\"encoding\":1,\"sample_rate_hz\":16000}", .kind = .json, .save = 2 } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "sn-spee-nimz"; pub const hint = " - put an NVIDIA API key (any value for a local NIM) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "lang", "en-US" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/health/ready", .say = "up" }, .{ .name = "text", .meth = .post, .help = "wav-file", .argn = 1, .urlz = "https://{{c.host}}/v1/audio/transcriptions", .body = "{\"file\":\"{{b1}}\",\"language\":\"{{c.lang}}\"}", .kind = .json, .live = true } };

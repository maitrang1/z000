const reqs = @import("rq-reqs-make.zig"); pub const name = "lt-lang-trcl"; pub const hint = " - put a Traceloop API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.traceloop.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "otlp-json", .argn = 1, .urlz = "https://{{c.host}}/v1/traces", .body = "{{j1}}", .kind = .json, .live = true } };

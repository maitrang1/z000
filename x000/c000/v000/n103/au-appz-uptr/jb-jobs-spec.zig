const reqs = @import("rq-reqs-make.zig"); pub const name = "au-appz-uptr"; pub const hint = " - put your project DSN in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.uptrace.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "uptrace-dsn", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "otlp-json", .argn = 1, .urlz = "https://{{c.host}}/v1/traces", .body = "{{j1}}", .kind = .json, .live = true } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ai-appz-insp"; pub const hint = " - put the Inspector ingestion key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Inspector-Key", "{{k}}" }, .{ "X-Inspector-Version", "3" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ingest.inspector.dev/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "path", .argn = 1, .urlz = "https://ingest.inspector.dev/", .body = "1", .kind = .file, .say = "sent", .live = true } };

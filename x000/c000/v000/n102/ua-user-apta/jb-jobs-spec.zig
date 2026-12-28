const reqs = @import("rq-reqs-make.zig"); pub const name = "ua-user-apta"; pub const hint = " - put the Aptabase app key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "eu.aptabase.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "App-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "sess name", .argn = 2, .urlz = "https://{{c.host}}/api/v0/event", .body = "{\"timestamp\":\"2026-01-01T00:00:00Z\",\"sessionId\":\"{{1}}\",\"eventName\":\"{{2}}\",\"systemProps\":{\"osName\":\"Linux\",\"sdkVersion\":\"cli@1\"}}", .kind = .json, .say = "sent", .live = true } };

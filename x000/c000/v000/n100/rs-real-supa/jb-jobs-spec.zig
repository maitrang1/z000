const reqs = @import("rq-reqs-make.zig"); pub const name = "rs-real-supa"; pub const hint = " - put the Supabase anon or service key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "apikey", "{{k}}" }, .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/rest/v1/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "chan text", .argn = 2, .urlz = "https://{{c.host}}/realtime/v1/api/broadcast", .body = "{\"messages\":[{\"topic\":\"{{1}}\",\"event\":\"mesg\",\"payload\":{\"text\":\"{{2}}\"}}]}", .kind = .json, .say = "sent", .live = true } };

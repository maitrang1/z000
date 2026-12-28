const reqs = @import("rq-reqs-make.zig"); pub const name = "vc-vide-clou"; pub const hint = " - put the Realtime app secret in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "rtc.live.cloudflare.com" }, .{ "appz", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .post, .urlz = "https://{{c.host}}/v1/apps/{{c.appz}}/sessions/new", .body = "", .kind = .text, .pick = "sessionId", .live = true }, .{ .name = "getz", .meth = .get, .help = "session", .argn = 1, .urlz = "https://{{c.host}}/v1/apps/{{c.appz}}/sessions/{{1}}" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "ma-musi-appl"; pub const hint = " - put a signed MusicKit developer JWT in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.music.apple.com" }, .{ "stor", "us" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/test", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/catalog/{{c.stor}}/search?term={{1}}&types=songs,albums,artists&limit=10" }, .{ .name = "song", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1/catalog/{{c.stor}}/songs/{{1}}" } };

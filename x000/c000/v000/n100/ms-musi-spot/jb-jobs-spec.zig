const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-musi-spot"; pub const hint = " - put an OAuth access token (client credentials; expires in 1h) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.spotify.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/search?q=a&type=track&limit=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/v1/search?q={{1}}&type=track&limit=10", .pick = "tracks.items[].name" } };

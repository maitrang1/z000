const reqs = @import("rq-reqs-make.zig"); pub const name = "nm-news-mnfx"; pub const hint = " - put a Miniflux API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Auth-Token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "feed", .meth = .get, .urlz = "https://{{c.host}}/v1/feeds" }, .{ .name = "unrd", .meth = .get, .urlz = "https://{{c.host}}/v1/entries?status=unread&limit=20", .pick = "entries[].title" }, .{ .name = "pull", .meth = .put, .urlz = "https://{{c.host}}/v1/feeds/refresh", .live = true } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "nm-news-mast"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "mastodon.social" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/trends/tags?limit=1", .say = "up" }, .{ .name = "tags", .meth = .get, .urlz = "https://{{c.host}}/api/v1/trends/tags", .pick = "[].name" }, .{ .name = "link", .meth = .get, .urlz = "https://{{c.host}}/api/v1/trends/links", .pick = "[].url" }, .{ .name = "post", .meth = .get, .urlz = "https://{{c.host}}/api/v1/trends/statuses", .pick = "[].url" } };

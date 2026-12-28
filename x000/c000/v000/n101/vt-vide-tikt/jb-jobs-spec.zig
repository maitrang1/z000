const reqs = @import("rq-reqs-make.zig"); pub const name = "vt-vide-tikt"; pub const hint = " - put a TikTok user access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "open.tiktokapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/user/info/?fields=open_id,display_name", .say = "up" }, .{ .name = "list", .meth = .post, .urlz = "https://{{c.host}}/v2/video/list/?fields=id,title,view_count,share_url", .body = "{\"max_count\":20}", .kind = .json, .pick = "data.videos" } };

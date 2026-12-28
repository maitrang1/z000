const reqs = @import("rq-reqs-make.zig"); pub const name = "vo-vide-orsh"; pub const hint = " - put an Orshot API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.orshot.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/studio/templates", .say = "up" }, .{ .name = "make", .meth = .post, .help = "tmpl json", .argn = 2, .urlz = "https://{{c.host}}/v1/studio/render", .body = "{\"templateId\":{{j1}},\"modifications\":{{j2}},\"response\":{\"type\":\"url\",\"format\":\"mp4\"}}", .kind = .json, .live = true } };

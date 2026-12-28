const reqs = @import("rq-reqs-make.zig"); pub const name = "ivv-imag-view-vlmr"; pub const hint = " - put a VLM Run API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.vlm.run" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/health", .say = "up" }, .{ .name = "desc", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/v1/image/generate", .body = "{\"images\":[\"{{1}}\"],\"domain\":\"image.caption\",\"model\":\"vlm-1\"}", .kind = .json, .live = true } };

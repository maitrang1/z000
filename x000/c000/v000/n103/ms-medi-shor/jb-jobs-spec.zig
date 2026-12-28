const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-medi-shor"; pub const hint = " - put a ShortPixel API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.shortpixel.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/api-status.php?key={{k}}", .say = "up" }, .{ .name = "shrn", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/v2/reducer.php", .body = "{\"key\":\"{{k}}\",\"plugin_version\":\"n000\",\"lossy\":1,\"wait\":20,\"urllist\":[\"{{1}}\"]}", .kind = .json, .live = true } };

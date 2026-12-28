const reqs = @import("rq-reqs-make.zig"); pub const name = "pb-prox-brig"; pub const hint = " - put a Bright Data API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.brightdata.com" }, .{ "zone", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/zone/get_active_zones", .say = "up" }, .{ .name = "getz", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/request", .body = "{\"zone\":\"{{c.zone}}\",\"url\":\"{{1}}\",\"format\":\"raw\"}", .kind = .json, .live = true } };

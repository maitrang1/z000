const reqs = @import("rq-reqs-make.zig"); pub const name = "pu-phot-unsp"; pub const hint = " - put an access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.unsplash.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Client-ID {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/photos?per_page=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "query", .argn = 1, .urlz = "https://{{c.host}}/search/photos?query={{1}}&per_page=20", .pick = "results[].urls.regular" } };

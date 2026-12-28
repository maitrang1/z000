const reqs = @import("rq-reqs-make.zig"); pub const name = "fn-file-nutr"; pub const hint = " - put a Nutrient DWS API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.nutrient.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/account/info", .say = "up" }, .{ .name = "conv", .meth = .post, .help = "link out-pdf", .argn = 2, .urlz = "https://{{c.host}}/build", .body = "{\"parts\":[{\"file\":{\"url\":\"{{1}}\"}}]}", .kind = .json, .save = 2, .live = true } };

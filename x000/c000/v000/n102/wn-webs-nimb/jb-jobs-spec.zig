const reqs = @import("rq-reqs-make.zig"); pub const name = "wn-webs-nimb"; pub const hint = " - put the Nimble API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://sdk.nimbleway.com/", .say = "up" }, .{ .name = "find", .meth = .post, .help = "quer", .argn = 1, .urlz = "https://sdk.nimbleway.com/v1/search", .body = "{\"query\":\"{{1}}\"}", .kind = .json, .pick = "results[]" } };

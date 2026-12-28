const reqs = @import("rq-reqs-make.zig"); pub const name = "ac-anml-cats"; pub const hint = " - put a TheCatAPI key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.thecatapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/breeds?limit=1", .say = "up" }, .{ .name = "rand", .meth = .get, .urlz = "https://{{c.host}}/v1/images/search", .pick = "[].url" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/breeds", .pick = "[].name" } };

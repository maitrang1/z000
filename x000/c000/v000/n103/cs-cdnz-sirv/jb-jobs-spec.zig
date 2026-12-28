const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cdnz-sirv"; pub const hint = " - put a Sirv access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.sirv.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/account", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/files/readdir?dirname=/", .pick = "contents[].filename" } };

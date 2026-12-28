const reqs = @import("rq-reqs-make.zig"); pub const name = "ud-user-desc"; pub const hint = " - put projectid:managementkey of Descope in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.descope.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://{{c.host}}/v1/mgmt/user/search", .body = "{\"limit\":1}", .kind = .json, .say = "up" }, .{ .name = "list", .meth = .post, .urlz = "https://{{c.host}}/v1/mgmt/user/search", .body = "{\"limit\":20}", .kind = .json, .pick = "users[].loginIds[]" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "pa-prox-apif"; pub const hint = " - put the Apify API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.apify.com/v2/users/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.apify.com/v2/users/me", .pick = "data.proxy.groups[]" }, .{ .name = "left", .meth = .get, .urlz = "https://api.apify.com/v2/users/me/limits", .pick = "data" } };

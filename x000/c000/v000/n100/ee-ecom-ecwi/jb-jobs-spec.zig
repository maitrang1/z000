const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-ecom-ecwi"; pub const hint = " - put the Ecwid secret token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "stor", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://app.ecwid.com/api/v3/{{c.stor}}/profile", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://app.ecwid.com/api/v3/{{c.stor}}/products?limit=50", .pick = "items[].name" }, .{ .name = "ordr", .meth = .get, .urlz = "https://app.ecwid.com/api/v3/{{c.stor}}/orders?limit=50", .pick = "items[]" } };

const reqs = @import("rq-reqs-make.zig"); pub const name = "uh-upti-hetr"; pub const hint = " - put the HetrixTools API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.hetrixtools.com/v3/uptime-monitors?per_page=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.hetrixtools.com/v3/uptime-monitors", .pick = "monitors[]" } };

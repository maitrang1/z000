const reqs = @import("rq-reqs-make.zig"); pub const name = "dl-dyna-luad"; pub const hint = " - put the LuaDNS email and API token as EMAIL:TOKEN in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" }, .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.luadns.com/v1/users/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.luadns.com/v1/zones" }, .{ .name = "recs", .meth = .get, .help = "zone", .argn = 1, .urlz = "https://api.luadns.com/v1/zones/{{1}}/records" } };

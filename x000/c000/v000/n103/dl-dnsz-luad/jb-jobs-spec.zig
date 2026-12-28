const reqs = @import("rq-reqs-make.zig"); pub const name = "dl-dnsz-luad"; pub const hint = " - put email:api_token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.luadns.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/users/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/zones", .pick = "[].name" }, .{ .name = "recs", .meth = .get, .help = "zone-iden", .argn = 1, .urlz = "https://{{c.host}}/v1/zones/{{1}}/records", .pick = "[]" } };

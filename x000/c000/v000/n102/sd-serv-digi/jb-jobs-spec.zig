const reqs = @import("rq-reqs-make.zig"); pub const name = "sd-serv-digi"; pub const hint = " - put a DigitalOcean API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.digitalocean.com" }, .{ "hosf", "" }, .{ "spac", "" }, .{ "keyf", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/account", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/functions/namespaces", .pick = "namespaces[].namespace" }, .{ .name = "acts", .meth = .get, .urlz = "https://{{c.host}}/v2/apps", .pick = "apps[].spec.name" } };
